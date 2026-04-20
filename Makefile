.PHONY: install build build-ios

AAR_FILE=mobile.aar
XCFRAMEWORK=Mobile.xcframework

install:
	go mod tidy && go get golang.org/x/mobile/bind && gomobile init

build: install
	rm -rf ./build && mkdir ./build && gomobile bind -target=android -androidapi=30 -ldflags="-checklinkname=0" -o ./build/$(AAR_FILE)

build-ios: install
	rm -rf ./build/$(XCFRAMEWORK) && mkdir -p ./build && gomobile bind -target=ios,iossimulator -ldflags="-checklinkname=0" -o ./build/$(XCFRAMEWORK)
