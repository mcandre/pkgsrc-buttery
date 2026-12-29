# pkgsrc-buttery: pkgsrc package for buttery

```sh
export PKGSRCDIR="${PKGSRCDIR:-/usr/pkgsrc}"
cd "$PKGSRCDIR/devel/git"
echo 'make install clean' | su -m root
git clone --depth 1 https://github.com/mcandre/pkgsrc-buttery.git "$PKGSRCDIR/graphics/buttery"
cd "$PKGSRCDIR/graphics/buttery"
echo 'make install clean' | su -m root
```
