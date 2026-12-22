@if not exist "multilib_llvm" mkdir "multilib_llvm"
@copy /Y Directory.Build.props ".\multilib_llvm\"
@pushd "multilib_llvm"

G:\CMakex64_W10\bin\cmake -G "Visual Studio 17" -A x64 -T ClangCL ../../../source ^
-DENABLE_MULTILIB=ON ^
-DMULTILIB_ARCHIVER="C:/Logiciels/LLVM/bin/llvm-ar.exe" ^
-DMULTILIB_CMAKE_ARGS="-DENABLE_LTO=ON" ^
-DEXTRA_LINK_FLAGS="/ASSEMBLYDEBUG:DISABLE;/GUARD:NO" ^
-DENABLE_SCC_EXT=ON ^
-DENABLE_LIBVMAF=ON ^
-DENABLE_MULTIVIEW=ON ^
-DENABLE_ALPHA=ON ^
-DENABLE_VAPOURSYNTH=ON ^
-DENABLE_AVISYNTH=ON ^
-DENABLE_HDR10_PLUS=ON ^
-DENABLE_SHARED=OFF ^
-DENABLE_CLI=ON ^
-DSTATIC_LINK_CRT=OFF ^
-DENABLE_LTO=ON ^
-DCMAKE_CXX_FLAGS_RELEASE="/sdl- /Oi /Ot /Oy /GT /GL /GF /GS- /Gy /Qpar /guard:cf- -Ofast -flto %~1"

@popd
