# $NetBSD$

BUTTERY_VERSION?=   0.0.0-git
PKGNAME=            buttery-${BUTTERY_VERSION}
CATEGORIES=         graphics
MASTER_SITES=       # none
MAINTAINER=         n4jm4@pm.me
HOMEPAGE=           https://github.com/mcandre/buttery
COMMENT=            Video and GIF editor with manual motion smoothing
LICENSE=            0BSD
USE_TOOLS+=         git go
NO_CHECKSUM=        yes
WRKSRC=             ${WRKDIR}/buttery
INSTALLATION_DIRS+= bin ${PKGMANDIR}/man1

do-fetch:
	${RUN} ${MKDIR} ${WRKDIR} && \
		if [ -d ${WRKSRC}/.git ]; then \
			git -C ${WRKSRC} pull --ff-only; \
		else \
			git clone --depth=1 https://github.com/mcandre/buttery.git ${WRKSRC}; \
		fi

do-build:
	${RUN} cd ${WRKSRC} && \
		${SETENV} ${MAKE_ENV} CGO_ENABLED=0 go build -trimpath -o ${WRKDIR}/buttery.bin ./cmd/buttery

do-install:
	${RUN} ${INSTALL_PROGRAM_DIR} ${DESTDIR}${PREFIX}/bin && \
		${INSTALL_PROGRAM} ${WRKDIR}/buttery.bin ${DESTDIR}${PREFIX}/bin/buttery && \
		${INSTALL_MAN_DIR} ${DESTDIR}${PREFIX}/${PKGMANDIR}/man1 && \
		${INSTALL_MAN} ${WRKSRC}/man/man1/buttery.1 ${DESTDIR}${PREFIX}/${PKGMANDIR}/man1/buttery.1

.include "../../lang/go/go-module.mk"
.include "../../mk/bsd.pkg.mk"
