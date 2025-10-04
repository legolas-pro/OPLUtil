#ifndef COMPILERCOMPATIBILITY_H
#define COMPILERCOMPATIBILITY_H

// Macros de compatibilidade entre GCC e MSVC

#ifdef _MSC_VER
    // MSVC não suporta __attribute__((packed))
    // Em MSVC, usamos #pragma pack
    #define PACKED_STRUCT struct
    #define PACKED_END __pragma(pack(pop))
    #define PACKED_START __pragma(pack(push, 1))
    
    // Definir ssize_t para MSVC se não existir
    #ifndef _SSIZE_T_DEFINED
        typedef long long ssize_t;
        #define _SSIZE_T_DEFINED
    #endif
    
#else
    // GCC e outros compiladores
    #define PACKED_STRUCT struct
    #define PACKED_END __attribute__((packed))
    #define PACKED_START
#endif

#endif // COMPILERCOMPATIBILITY_H

