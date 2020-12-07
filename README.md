# zproto
Protocol buffer files for Zai & ZaiFS

# Dependencies

* Go
* Protoc 3.8.0

# Usage

+ Write your own protocol file in proto folder.
+ Run `make` to generate go code.
    We generate all go codes in pkg folder.
+ Update the dependent projects.

# Multiple `protoc` Versions

If you need to override your version of `protoc` because you have a later version you can install the correct version like so:

```bash
PROTOC_VERSION=3.8.0
case `uname` in
  'Darwin') export OS='osx';; 
  'Linux') export OS='linux';;
esac
curl -L https://github.com/google/protobuf/releases/download/v$PROTOC_VERSION/protoc-$PROTOC_VERSION-$OS-x86_64.zip -o protoc.zip &&\
unzip protoc.zip -d protoc &&\
rm protoc.zip
```

Then you can run `PATH="$(pwd)/protoc/bin:$PATH" make`
