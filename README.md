example-utf8-mac-notarization
====

This is a project to reproduce the problem of the macOS app that is judged to be corrupted by GateKeeper when copied from dmg in Finder.

All source codes used in the experiment are published in this repository.

## Environment

Tested in the following environment.

- macOS 15.6 (Apple Silicon)
- Xcode 16.4

## Reproduce the problem

I created a very simple macOS application. When the application launches, retrieves and presents the content of `ガ.txt` from a dependent Swift Package named `Foo`.

You can reproduce the GateKeeper problem by downloading the dmg file from the [Releases](https://github.com/mtgto/example-utf8-mac-notarization/releases) and by running the `codesign` command on the bundle you mounted disk image and the bundle that copied it to `/Applications`.

### A disk image with dmg mounted

codesign says there is no problem.

```console
❯ codesign --verify --deep --verbose /Volumes/example-utf8-mac-notarization/example-utf8-mac-notarization.app
/Volumes/example-utf8-mac-notarization/example-utf8-mac-notarization.app: valid on disk
/Volumes/example-utf8-mac-notarization/example-utf8-mac-notarization.app: satisfies its Designated Requirement
```

### Copying from a disk image to `/Applications` in Finder

codesign says there is file-issues.

```console
❯ codesign --verify --deep --verbose /Applications/example-utf8-mac-notarization.app
/Applications/example-utf8-mac-notarization.app: a sealed resource is missing or invalid
file added: /Applications/example-utf8-mac-notarization.app/Contents/Resources/Foo_Foo.bundle/Contents/Resources/ガ.txt
file missing: /Applications/example-utf8-mac-notarization.app/Contents/Resources/Foo_Foo.bundle/Contents/Resources/ガ.txt
```

### NOTE

- In my opinion, this problem is related to the so-called NFC/NFD normalization. The Finder normalizes the file name NFD when copying from the mounted APFS disk image to the APFS system disk. However, when verifying with `codesign`, it seems that the normalized file is recognized as another resource file.
- This problem seems to occur only in the resource file of the dependent Swift Package. When adding a file name that causes NFC/NFD problems as a resource without using Swift Package, there was no problem copying from a disk image to `/Applications` in Finder.
- In the Swift Package that contains files with file names that cause NFC/NFD problems as a resource, `Bundle.module.url(forResource: "ガ", withExtension: "txt")` returns nil against the intention.
