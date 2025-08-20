# SPDX-FileCopyrightText: 2003 Argonne National Laboratory
#
# SPDX-License-Identifier: EPICS

TOP=../..

include $(TOP)/configure/CONFIG
# include "asyn.dbd"
#----------------------------------------
#  ADD MACRO DEFINITIONS AFTER THIS LINE
#=============================

#=============================
# Build the IOC application

PROD_IOC = ex8
# ex8.dbd will be created and installed
DBD += ex8.dbd

# ex8.dbd will be made up from these files:
ex8_DBD += base.dbd

# Include dbd files from all support applications:
ex8_DBD += stream-base.dbd
ex8_DBD += asyn.dbd
ex8_DBD += drvAsynIPPort.dbd

# Add all the support libraries needed by this IOC
ex8_LIBS += stream
ex8_LIBS += asyn

# ex8_registerRecordDeviceDriver.cpp derives from ex8.dbd
ex8_SRCS += ex8_registerRecordDeviceDriver.cpp

# Build the main IOC entry point on workstation OSs.
ex8_SRCS_DEFAULT += ex8Main.cpp
ex8_SRCS_vxWorks += -nil-

# Add support from base/src/vxWorks if needed
#ex8_OBJS_vxWorks += $(EPICS_BASE_BIN)/vxComLibrary



# Link QSRV (pvAccess Server) if available
ifdef EPICS_QSRV_MAJOR_VERSION
    ex8_LIBS += qsrv
    ex8_LIBS += $(EPICS_BASE_PVA_CORE_LIBS)
    ex8_DBD += PVAServerRegister.dbd
    ex8_DBD += qsrv.dbd
endif

# Finally link to the EPICS Base libraries
ex8_LIBS += $(EPICS_BASE_IOC_LIBS)

#===========================

include $(TOP)/configure/RULES
#----------------------------------------
#  ADD RULES AFTER THIS LINE

