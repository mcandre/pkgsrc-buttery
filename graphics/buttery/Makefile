# $NetBSD$

BUTTERY_VERSION?=   0.0.0-git
PKGNAME=	        buttery-${BUTTERY_VERSION}
CATEGORIES=	        graphics
MASTER_SITES=	    # none
MAINTAINER=	        n4jm4@pm.me
HOMEPAGE=	        https://github.com/mcandre/buttery
COMMENT=	        a video editor with manual motion smoothing
LICENSE=	        0BSD
GIT_REPOSITORIES=	buttery
GIT_REPO.buttery=	https://github.com/mcandre/buttery.git
GIT_MODULE.buttery=	buttery
USE_TOOLS+=	        git go
GO_BUILD_PATTERN=	.

do-build:
	${RUN} cd ${WRKSRC}/buttery && \
		${SETENV} ${MAKE_ENV} CGO_ENABLED=0 go build -trimpath -o ${WRKDIR}/buttery .

do-install:
	${RUN} ${INSTALL_PROGRAM_DIR} ${DESTDIR}${PREFIX}/bin && \
		${INSTALL_PROGRAM} ${WRKDIR}/buttery ${DESTDIR}${PREFIX}/bin/buttery

.include "../../wip/mk/git-package.mk"
.include "../../lang/go/go-module.mk"
.include "../../mk/bsd.pkg.mk"
