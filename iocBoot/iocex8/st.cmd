#!../../bin/linux-x86_64/ex8

#- SPDX-FileCopyrightText: 2005 Argonne National Laboratory
#-
#- SPDX-License-Identifier: EPICS

#- You may have to change ex8 to something else
#- everywhere it appears in this file



< envPaths

## Register all support components
dbLoadDatabase "../../dbd/ex8.dbd"
ex8_registerRecordDeviceDriver(pdbbase) 

## Load record instances
#dbLoadRecords("../../db/ex8.db","user=iocadm")
dbLoadRecords("../../ex8App/Db/stream_sim.db", "user=iocadm")

# Connect to simulator through asyn IP Port
drvAsynIPPortConfigure("DEV1", "127.0.0.1:5555")

# Provide path to the protocol file(s)
epicsEnvSet("STREAM_PROTOCOL_PATH", "${TOP}/db/")

iocInit()

## Start any sequence programs
#seq sncex8,"user=iocadm"
