//
//  WavyTextParams.h
//  WavyWords
//
//  Inspired by Matt54
//  https://gist.github.com/Matt54/44177659cbac7e384282307f18e871f9
//


#ifndef WavyTextParams_h
#define WavyTextParams_h

#include <simd/simd.h>

struct WavyTextParams {
    float amplitude;
    float phase;
    float phaseScale;
    simd_float3 offsetFactors;
};

#endif /* WavyTextParams_h */
