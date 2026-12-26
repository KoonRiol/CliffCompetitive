#version 330
#extension GL_ARB_separate_shader_objects : require

#ifdef GLINT
#include <minecraft:globals.glsl>
#endif
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;

#ifdef DISSOLVE
uniform sampler2D DissolveMaskSampler;
#endif

#ifdef GLINT
uniform sampler2D GlintSampler;
#endif

layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
#ifdef PER_FACE_LIGHTING
layout(location = 2) in vec4 vertexPerFaceColorBack;
layout(location = 3) in vec4 vertexPerFaceColorFront;
#else
layout(location = 2) in vec4 vertexColor;
#endif

#ifndef EMISSIVE
layout(location = 4) in vec4 lightMapColor;
#endif

#ifndef NO_OVERLAY
layout(location = 5) in vec4 overlayColor;
#endif

layout(location = 6) in vec2 texCoord0;
#ifdef GLINT
layout(location = 7) in vec2 texCoordGlint;
#endif

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif

vec4 calculateFinalColor(vec4 color) {
    #ifndef NO_OVERLAY
    color.rgb = mix(overlayColor.rgb, color.rgb, overlayColor.a);
    #endif

    #ifndef EMISSIVE
    color *= lightMapColor;
    #endif

    #ifdef GLINT
    vec4 glintColor = GlintAlpha * texture(GlintSampler, texCoordGlint);
    // Matches BlendFuntion.GLINT
    color.rgb += glintColor.rgb * glintColor.rgb;
    #endif

    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    vec4 fogColor = vec4(FogColor.rgb * color.a, FogColor.a);
    #else
    vec4 fogColor = FogColor;
    #endif

    return apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, fogColor);
}


layout(location = 8) in vec2 texCoordRight;
layout(location = 9) in vec2 texCoordLeft;
layout(location = 10) flat in int vIsWorld;
layout(location = 11) in vec3 vLocalPos;
layout(location = 12) flat in int vIsLeftArm;
layout(location = 13) flat in float vRatio;

bool isSlim() {
    vec4 samp1 = texelFetch(Sampler0, ivec2(54, 20), 0);
    vec4 samp2 = texelFetch(Sampler0, ivec2(55, 20), 0);
    return samp1.a < 0.1 || (((samp1.r + samp1.g + samp1.b) < 0.1) && ((samp2.r + samp2.g + samp2.b) < 0.1) && samp1.a > 0.9 && samp2.a > 0.9);
}

vec2 getArmUV(vec2 headUV, bool slim, bool isLeftSideGlobal) {
    float u = headUV.x * 64.0; float v = headUV.y * 64.0;
    bool isHat = u >= 32.0; float local_u = mod(u, 8.0); float local_v = mod(v, 8.0);
    vec2 armUV = vec2(0.0); int face = -1; float base_u = isHat ? u - 32.0 : u;
    if (v >= 8.0 && v <= 16.0) {
        if (base_u >= 8.0 && base_u <= 16.0) face = 0;
        else if (base_u >= 24.0 && base_u <= 32.0) face = 1;
        else if (base_u >= 0.0 && base_u <= 8.0) face = 2;
        else if (base_u >= 16.0 && base_u <= 24.0) face = 3;
    } else if (v >= 0.0 && v <= 8.0) {
        if (base_u >= 8.0 && base_u <= 16.0) face = 4;
        else if (base_u >= 16.0 && base_u <= 24.0) face = 5;
    }
    float startX = 0.0, endX = 0.0, startY = 0.0, endY = 0.0;
    bool swapUV = false; bool isLeftArm = isLeftSideGlobal; 
    if (!isLeftArm) {
        if (face == 0) { startX = slim ? 47.0 : 48.0; endX = slim ? 50.0 : 52.0; startY = 20.0; endY = 16.0; swapUV = false; }
        else if (face == 1) { startX = slim ? 47.0 : 48.0; endX = 44.0; startY = 20.0; endY = 16.0; swapUV = false; }
        else if (face == 2) { startX = 44.0; endX = 40.0; startY = 20.0; endY = 32.0; swapUV = true; }
        else if (face == 3) { startX = slim ? 47.0 : 48.0; endX = slim ? 51.0 : 52.0; startY = 32.0; endY = 20.0; swapUV = true; }
        else if (face == 4) { startX = 44.0; endX = slim ? 47.0 : 48.0; startY = 20.0; endY = 32.0; swapUV = false; }
        else if (face == 5) { startX = slim ? 54.0 : 56.0; endX = slim ? 51.0 : 52.0; startY = 20.0; endY = 32.0; swapUV = false; }
    } else {
        if (face == 0) { startX = slim ? 39.0 : 40.0; endX = slim ? 42.0 : 44.0; startY = 52.0; endY = 48.0; swapUV = false; }
        else if (face == 1) { startX = slim ? 39.0 : 40.0; endX = 36.0; startY = 52.0; endY = 48.0; swapUV = false; }
        else if (face == 2) { startX = 36.0; endX = 32.0; startY = 52.0; endY = 64.0; swapUV = true; }
        else if (face == 3) { startX = slim ? 39.0 : 40.0; endX = slim ? 43.0 : 44.0; startY = 64.0; endY = 52.0; swapUV = true; }
        else if (face == 4) { startX = 36.0; endX = slim ? 39.0 : 40.0; startY = 52.0; endY = 64.0; swapUV = false; }
        else if (face == 5) { startX = slim ? 46.0 : 48.0; endX = slim ? 43.0 : 44.0; startY = 52.0; endY = 64.0; swapUV = false; }
    }
    if (face == -1) return headUV;
    if (swapUV) { armUV.x = mix(startX, endX, local_v / 8.0); armUV.y = mix(startY, endY, local_u / 8.0); }
    else { armUV.x = mix(startX, endX, local_u / 8.0); armUV.y = mix(startY, endY, local_v / 8.0); }
    if (isHat) { if (isLeftArm) armUV.x += 16.0; else armUV.y += 16.0; }
    return armUV / 64.0;
}

void main() {
    
    vec2 texCoord = texCoord0;
    bool isHand = false;
    bool isLeftSideGlobal = false;
    bool isArmUVRange = false;
    // Arm UV remapping assumes a 64x64 player skin. In particular, the 32x32
    // trident entity texture must keep its original UVs on the solid render pass.
    bool isSkinTexture = all(equal(textureSize(Sampler0, 0), ivec2(64, 64)));
    if (vIsWorld == 1 && isSkinTexture) {
        isArmUVRange = (texCoord0.y < 0.26) || (texCoord0.x >= 0.5 && texCoord0.y >= 0.15);
        vec3 dPosdx = dFdx(vLocalPos);
        vec3 dPosdy = dFdy(vLocalPos);
        vec2 dUVdx = dFdx(texCoord0);
        vec2 dUVdy = dFdy(texCoord0);
        float det = dUVdx.x * dUVdy.y - dUVdx.y * dUVdy.x;
        if (abs(det) > 1e-9) {
            vec3 dPosdu = ( dUVdy.y * dPosdx - dUVdx.y * dPosdy) / det;
            vec3 dPosdv = (-dUVdy.x * dPosdx + dUVdx.x * dPosdy) / det;
            float width = length(dPosdu) * 0.125;
            float height = length(dPosdv) * 0.125;
            float minDim = min(width, height);
            float maxDim = max(width, height);
            if (minDim > 0.0001) {
                float aspect = maxDim / minDim;
                if (isArmUVRange) {
                    float tol = 0.02; float strictTol = 0.015;
                    bool isRightSide = abs(aspect - 2.88) < tol || abs(aspect - 2.94) < tol || abs(aspect - 3.294) < tol || abs(aspect - 1.121) < strictTol || abs(aspect - 1.02) < strictTol;
                    bool isLeftSide = abs(aspect - 3.06) < tol || abs(aspect - 2.97) < tol || abs(aspect - 3.500) < tol || abs(aspect - 1.176) < strictTol || abs(aspect - 1.03) < strictTol;
                    if (isLeftSide) isLeftSideGlobal = true;
                    bool isArmSquare = abs(aspect - 1.000) < tol && maxDim < 0.35;
                    bool isSlimFront = abs(aspect - 4.0) < tol || abs(aspect - 3.8) < tol || abs(aspect - 4.2) < tol;
                    bool isSlimTop = abs(aspect - 1.333) < tol;
                    if (isRightSide || isLeftSide || isArmSquare || isSlimFront || isSlimTop) {
                        isHand = true;
                    }
                }
            }
        }
    }
    if (isHand) {
        texCoord = getArmUV(texCoord0, isSlim(), isLeftSideGlobal);
    }

    vec4 color = texture(Sampler0, texCoord);

    #ifdef OIT_ADDITIVE
    color.a = min(0.99, color.a);
    #endif

    #ifdef ALPHA_CUTOUT
    if (color.a < ALPHA_CUTOUT) {
        discard;
    }
    #endif

    #ifdef PER_FACE_LIGHTING
    vec4 faceVertexColor = gl_FrontFacing ? vertexPerFaceColorFront : vertexPerFaceColorBack;
    #else
    vec4 faceVertexColor = vertexColor;
    #endif

    #ifdef DISSOLVE
    if (faceVertexColor.a < texture(DissolveMaskSampler, texCoord0).a) {
        discard;
    }
    // The dissolve effect entirely replaces translucency
    faceVertexColor.a = 1.0;
    #endif

    color *= faceVertexColor * ColorModulator;

    #ifdef GLINT
    color.a = max(color.a, GlintAlpha);
    #endif

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}
