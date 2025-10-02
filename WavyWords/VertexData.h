//
//  VertexData.h
//  WavyWords
//
//  Inspired by Matt54
//  https://gist.github.com/Matt54/44177659cbac7e384282307f18e871f9
//

#include <simd/simd.h>

#ifndef VertexData_h
#define VertexData_h

struct VertexData {
    simd_float3 position;
    simd_float3 normal;
    simd_float2 uv;
};

#endif /* VertexData_h */
