//
//  AnimateWavyTextVertices.metal
//  WavyWords
//
//  Inspired by Matt54
//  https://gist.github.com/Matt54/44177659cbac7e384282307f18e871f9
//

#include <metal_stdlib>
using namespace metal;

#include "VertexData.h"
#include "WavyTextParams.h"

kernel void AnimateWavyTextVertices(device VertexData* outVertices [[buffer(0)]],
                                    device const VertexData* inVertices [[buffer(1)]],
                                    constant WavyTextParams& params [[buffer(2)]],
                                    uint id [[thread_position_in_grid]])

{
    VertexData v = inVertices[id];
    float phase = params.phase + v.position.x * params.phaseScale;
    float offset = params.amplitude * sin(phase);
    v.position.x += offset * params.offsetFactors.x;
    v.position.y += offset * params.offsetFactors.y;
    v.position.z += offset * params.offsetFactors.z;
    outVertices[id] = v;
}
