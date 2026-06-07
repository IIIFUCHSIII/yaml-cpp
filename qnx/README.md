# yaml-cpp QNX port

## Compile instructions

### Source your QNX SDP
```
source ~/qnx800/qnxsdp-env.sh
```

### Switch into the qnx subdirectory and build yaml-cpp
```
make install -j4
```
You can enable to build the tests with BUILD_TESTING=ON and set a staging directory with INSTALL_ROOT=/path/to/staging/directory, e.g. 
```
INSTALL_ROOT=/home/fuchs/stage BUILD_TESTING=ON make install -j4
```

### Build Problems
With a default QNX CMake Toolchain yaml-cpp builds and works fine, when tests are not enabled. Enabling the tests results in several problems:
1. googletest requires regex, which needs to be linked explicitly in QNX builds.
2. q++ by default has narrowing conversion errors enabled, which will cause the build to fail (binary_test.cpp:11:38: error: narrowing conversion of '-58' from 'int' to 'char'). This can be disabled with -Wnarrowing
3. NodeTest.FloatingPrecisionDouble will fail, since the tests use EXPECT_TRUE instead of EXPECT_DOUBLE_EQ in the original project, which leads to tiny floating point inaccuracies causing the test failure.

For problem 1 and 2 additional flags were added to common.mk, that are only enabled for the test build. Problem 3 was fixed in source code.

### Running tests

There is a shell script copyToTarget.sh that copies all required files via scp into a bin/ and lib/ directory of the specified user. 

Usage: 
```
./copyToTarget.sh <targetuser@ip> <arch>
```
E.g.:
```
./copyToTarget.sh qnxuser@192.168.1.2 aarch64
```

To run the tests ssh into the target, switch into the bin directory, mark all files as executable and execute the binary yaml-cpp-tests. Make sure the lib directory is part of the PATH variable.

```
ssh targetuser@ip
cd bin
chmod +x *
./ yaml-cpp-tests
```

Expected outcome: 1019 tests from 17 test cases should PASS, 8 tests have been disabled in the original project. This is identical behavior to Linux.
