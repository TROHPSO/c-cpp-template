# Replace the value by yours 
USER =your_username
EXE  =myproject.exe


all: 
	reconfigure compile run

configure: # First time using the template needed to configure VCPKG
	cmake -S . -B build -G Ninja ^ -DCMAKE_TOOLCHAIN_FILE=C:/Users/$(USER)/scoop/apps/vcpkg/current/scripts/buildsystems/vcpkg.cmake

reconfigure: # Use reconfigure rule when adding new library in vcpkg.json
	cmake -S . -B build

compile:
	cmake --build build

run:
	./build/$(EXE)

