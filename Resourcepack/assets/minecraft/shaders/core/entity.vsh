#version 330
#extension GL_ARB_separate_shader_objects : require

#if defined(PER_FACE_LIGHTING) || !defined(NO_CARDINAL_LIGHTING)
#include <minecraft:light.glsl>
#endif
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
layout(location = 3) in ivec2 UV1;
layout(location = 4) in ivec2 UV2;
layout(location = 5) in vec3 Normal;

#if !defined(NO_OVERLAY) && !defined(OIT_ALPHA_ONLY)
uniform sampler2D Sampler1;
#endif

#if !defined(EMISSIVE) && !defined(OIT_ALPHA_ONLY)
uniform sampler2D Sampler2;
#endif

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;

#ifdef PER_FACE_LIGHTING
layout(location = 2) out vec4 vertexPerFaceColorBack;
layout(location = 3) out vec4 vertexPerFaceColorFront;
#else
layout(location = 2) out vec4 vertexColor;
#endif

#ifndef EMISSIVE
layout(location = 4) out vec4 lightMapColor;
#endif

#ifndef NO_OVERLAY
layout(location = 5) out vec4 overlayColor;
#endif

layout(location = 6) out vec2 texCoord0;
#ifdef GLINT
layout(location = 7) out vec2 texCoordGlint;
#endif


layout(location = 8) out vec2 texCoordRight;
layout(location = 9) out vec2 texCoordLeft;
layout(location = 10) flat out int vIsWorld;
layout(location = 11) out vec3 vLocalPos;
layout(location = 12) flat out int vIsLeftArm;
layout(location = 13) flat out float vRatio;



void main() {

    vLocalPos = (ModelViewMat * vec4(Position, 1.0)).xyz;
    vIsLeftArm = 0;
    float scaleX = length(ModelViewMat[0].xyz);
    float scaleZ = length(ModelViewMat[2].xyz);
    float ratio = 1.0;
    if (scaleZ > 0.0001) {
        ratio = scaleX / scaleZ;
        if (ratio < 0.71 || (ratio > 0.80 && ratio < 0.946)) {
            vIsLeftArm = 1;
        }
    }

    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);

#ifdef PER_FACE_LIGHTING
    vec2 light = minecraft_compute_light(Light0_Direction, Light1_Direction, Normal);
    vertexPerFaceColorBack = minecraft_mix_light_separate(-light, Color);
    vertexPerFaceColorFront = minecraft_mix_light_separate(light, Color);
#elif defined(NO_CARDINAL_LIGHTING)
    vertexColor = Color;
#else
    vertexColor = minecraft_mix_light(Light0_Direction, Light1_Direction, Normal, Color);
#endif

#if !defined(EMISSIVE) && !defined(OIT_ALPHA_ONLY)
    lightMapColor = sample_lightmap(Sampler2, UV2);
#endif

#if !defined(NO_OVERLAY) && !defined(OIT_ALPHA_ONLY)
    overlayColor = texelFetch(Sampler1, UV1, 0);
#endif

    texCoord0 = UV0;

#ifdef APPLY_TEXTURE_MATRIX
    texCoord0 = (TextureMat * vec4(UV0, 0.0, 1.0)).xy;
#endif

#ifdef GLINT
    texCoordGlint = (TextureMat * vec4(UV0, 0.0, 1.0)).xy;
#endif

    texCoordRight = texCoord0;
    texCoordLeft = texCoord0;
    vIsWorld = 0;
    if (ProjMat[2][3] != 0.0 && abs(ModelViewMat[3][3] - 1.0) < 0.001) {
        vIsWorld = 1;
        int face = (int(gl_VertexIndex) % 48) / 4;
        int vertex = int(gl_VertexIndex) % 4;
        bool isOuter = face >= 6;
        int localFace = face % 6;
        vec2 baseUV; vec2 size; int rot;
        if (vIsLeftArm == 1) { // Left Arm
            if (localFace == 0) { baseUV = vec2(16, 26); size = vec2(-2, -6); rot = 270; }
            else if (localFace == 1) { baseUV = vec2(20, 26); size = vec2(-2, -6); rot = 90; }
            else if (localFace == 2) { baseUV = vec2(20, 32); size = vec2(2, 6); rot = 0; }
            else if (localFace == 3) { baseUV = vec2(22, 26); size = vec2(-2, 6); rot = 0; }
            else if (localFace == 4) { baseUV = vec2(20, 26); size = vec2(2, -2); rot = 0; }
            else { baseUV = vec2(18, 24); size = vec2(2, 2); rot = 180; }
            if (isOuter) { baseUV.x += 16.0; }
        } else { // Right Arm
            if (localFace == 0) { baseUV = vec2(22, 16); size = vec2(2, 6); rot = 90; }
            else if (localFace == 1) { baseUV = vec2(24, 10); size = vec2(-2, -6); rot = 90; }
            else if (localFace == 2) { baseUV = vec2(24, 16); size = vec2(2, 6); rot = 0; }
            else if (localFace == 3) { baseUV = vec2(26, 10); size = vec2(-2, 6); rot = 0; }
            else if (localFace == 4) { baseUV = vec2(24, 10); size = vec2(2, -2); rot = 0; }
            else { baseUV = vec2(22, 8); size = vec2(2, 2); rot = 180; }
            if (isOuter) { baseUV.x += 16.0; }
        }
        vec2 uv;
        if (rot == 0) {
            if (vertex == 0) uv = baseUV;
            else if (vertex == 1) uv = baseUV + vec2(0, size.y);
            else if (vertex == 2) uv = baseUV + size;
            else if (vertex == 3) uv = baseUV + vec2(size.x, 0);
        } else if (rot == 90) {
            if (vertex == 0) uv = baseUV + vec2(size.x, 0);
            else if (vertex == 1) uv = baseUV;
            else if (vertex == 2) uv = baseUV + vec2(0, size.y);
            else if (vertex == 3) uv = baseUV + size;
        } else if (rot == 180) {
            if (vertex == 0) uv = baseUV + size;
            else if (vertex == 1) uv = baseUV + vec2(size.x, 0);
            else if (vertex == 2) uv = baseUV;
            else if (vertex == 3) uv = baseUV + vec2(0, size.y);
        } else if (rot == 270) {
            if (vertex == 0) uv = baseUV + vec2(0, size.y);
            else if (vertex == 1) uv = baseUV + size;
            else if (vertex == 2) uv = baseUV + vec2(size.x, 0);
            else if (vertex == 3) uv = baseUV;
        }
        texCoordRight = uv / 64.0;
        texCoordLeft = uv / 64.0;
    }

}