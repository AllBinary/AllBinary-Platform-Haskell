{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2026 AllBinary 
--  
-- By agreeing to this license you and any business entity you represent are 
-- legally bound to the AllBinary Open License Version 1 legal agreement. 
--  
-- You may obtain the AllBinary Open License Version 1 legal agreement from 
-- AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
--  
-- Created By: Travis Berthelot 
--   
-- Generated Code Do Not Modify
-- package org.allbinary.logic.io.file
module CommonDataFileStrings where

import AllBinaryJava
import qualified JavaFieldOf
import Data.IORef
import Data.Bits
import Data.Char hiding (GeneralCategory (..))
import Data.Int
import Data.Word
import Data.List hiding (List)
import Data.Function (fix)
import Control.Monad
import Control.Exception
import Control.Concurrent (threadDelay)
import Numeric (showHex)
import System.IO
import System.IO.Unsafe (unsafePerformIO)
import qualified GHC.Float

default (Int, Int64, Double)

data CommonDataFileStrings = CommonDataFileStrings
    { header_ :: JavaHeader
    , xML :: IORef (String)
    , _XML :: IORef (String)
    , jSON :: IORef (String)
    , _JSON :: IORef (String)
    , xSL :: IORef (String)
    , _XSL :: IORef (String)
    , jAVA :: IORef (String)
    , _JAVA :: IORef (String)
    , kT :: IORef (String)
    , _KT :: IORef (String)
    , tS :: IORef (String)
    , _TS :: IORef (String)
    , jS :: IORef (String)
    , _JS :: IORef (String)
    , cPP :: IORef (String)
    , _CPP :: IORef (String)
    , h :: IORef (String)
    , _H :: IORef (String)
    , pY :: IORef (String)
    , _PY :: IORef (String)
    , gO :: IORef (String)
    , _GO :: IORef (String)
    , cS :: IORef (String)
    , _CS :: IORef (String)
    , aDB :: IORef (String)
    , _ADB :: IORef (String)
    , aDS :: IORef (String)
    , _ADS :: IORef (String)
    , aDA :: IORef (String)
    , _ADA :: IORef (String)
    , rUST :: IORef (String)
    , _RUST :: IORef (String)
    , c :: IORef (String)
    , _C :: IORef (String)
    , cSHARP :: IORef (String)
    , _CSHARP :: IORef (String)
    , eRL :: IORef (String)
    , _ERL :: IORef (String)
    , hS :: IORef (String)
    , _HS :: IORef (String)
    , hX :: IORef (String)
    , _HX :: IORef (String)
    , lUA :: IORef (String)
    , _LUA :: IORef (String)
    , pAS :: IORef (String)
    , _PAS :: IORef (String)
    , mL :: IORef (String)
    , _ML :: IORef (String)
    , pL :: IORef (String)
    , _PL :: IORef (String)
    , rB :: IORef (String)
    , _RB :: IORef (String)
    , zIG :: IORef (String)
    , _ZIG :: IORef (String)
    , pM :: IORef (String)
    , _PM :: IORef (String)
    , kTS :: IORef (String)
    , _KTS :: IORef (String)
    , cBL :: IORef (String)
    , _CBL :: IORef (String)
    , cOB :: IORef (String)
    , _COB :: IORef (String)
    , f90 :: IORef (String)
    , _F90 :: IORef (String)
    , f :: IORef (String)
    , _F :: IORef (String)
    , dART :: IORef (String)
    , _DART :: IORef (String)
    , eX :: IORef (String)
    , _EX :: IORef (String)
    , eXS :: IORef (String)
    , _EXS :: IORef (String)
    , m :: IORef (String)
    , _M :: IORef (String)
    , sWIFT :: IORef (String)
    , _SWIFT :: IORef (String)
    , aSM :: IORef (String)
    , _ASM :: IORef (String)
    , s :: IORef (String)
    , _S :: IORef (String)
    , nIM :: IORef (String)
    , _NIM :: IORef (String)
    , vALA :: IORef (String)
    , _VALA :: IORef (String)
    , lISP :: IORef (String)
    , _LISP :: IORef (String)
    , rKT :: IORef (String)
    , _RKT :: IORef (String)
    , sCM :: IORef (String)
    , _SCM :: IORef (String)
    , aS :: IORef (String)
    , _AS :: IORef (String)
    , oBX :: IORef (String)
    , _OBX :: IORef (String)
    , sCALA :: IORef (String)
    , _SCALA :: IORef (String)
    , gROOVY :: IORef (String)
    , _GROOVY :: IORef (String)
    , jL :: IORef (String)
    , _JL :: IORef (String)
    , tCL :: IORef (String)
    , _TCL :: IORef (String)
    , wREN :: IORef (String)
    , _WREN :: IORef (String)
    , jANET :: IORef (String)
    , _JANET :: IORef (String)
    , gR :: IORef (String)
    , _GR :: IORef (String)
    , eLM :: IORef (String)
    , _ELM :: IORef (String)
    , kOTLIN :: IORef (String)
    , tYPESCRIPT :: IORef (String)
    , jAVASCRIPT :: IORef (String)
    , c_PLUS_PLUS :: IORef (String)
    , pYTHON :: IORef (String)
    , c_SHARP :: IORef (String)
    , rUST_NAME :: IORef (String)
    , rUBY :: IORef (String)
    , pERL :: IORef (String)
    , oBJECT_PASCAL :: IORef (String)
    , oCAML :: IORef (String)
    , hASKELL :: IORef (String)
    , hAXE :: IORef (String)
    , eRLANG :: IORef (String)
    , cOBOL :: IORef (String)
    , fORTRAN :: IORef (String)
    , eLIXIR :: IORef (String)
    , oBJECTIVE_C :: IORef (String)
    , rACKET :: IORef (String)
    , sCHEME :: IORef (String)
    , aCTIONSCRIPT :: IORef (String)
    , oBERON_PLUS :: IORef (String)
    , jULIA :: IORef (String)
    , gRAIN :: IORef (String)
    , cPLUSPLUS :: IORef (String)
    , gOLANG :: IORef (String)
    , cSHARP_ALIAS :: IORef (String)
    , c23 :: IORef (String)
    , pASCAL :: IORef (String)
    , oBJECT_PASCAL_ALIAS :: IORef (String)
    , oBJC :: IORef (String)
    , oBJECTIVE_C_ALIAS :: IORef (String)
    , aSSEMBLY :: IORef (String)
    , cOMMON_LISP :: IORef (String)
    , oBERON :: IORef (String)
    , oBERON_PLUS_ALIAS :: IORef (String)
    , kT_SHORT_NAME :: IORef (String)
    , tS_SHORT_NAME :: IORef (String)
    , jS_SHORT_NAME :: IORef (String)
    , cPP_SHORT_NAME :: IORef (String)
    , pY_SHORT_NAME :: IORef (String)
    , gO_SHORT_NAME :: IORef (String)
    , cS_SHORT_NAME :: IORef (String)
    , aDA_SHORT_NAME :: IORef (String)
    , rUST_SHORT_NAME :: IORef (String)
    , lUA_SHORT_NAME :: IORef (String)
    , c_SHORT_NAME :: IORef (String)
    , zIG_SHORT_NAME :: IORef (String)
    , rB_SHORT_NAME :: IORef (String)
    , pL_SHORT_NAME :: IORef (String)
    , pAS_SHORT_NAME :: IORef (String)
    , mL_SHORT_NAME :: IORef (String)
    , hS_SHORT_NAME :: IORef (String)
    , hX_SHORT_NAME :: IORef (String)
    , eRL_SHORT_NAME :: IORef (String)
    , cBL_SHORT_NAME :: IORef (String)
    , f90_SHORT_NAME :: IORef (String)
    , dART_SHORT_NAME :: IORef (String)
    , eX_SHORT_NAME :: IORef (String)
    , oBJC_SHORT_NAME :: IORef (String)
    , sWIFT_SHORT_NAME :: IORef (String)
    , aSM_SHORT_NAME :: IORef (String)
    , nIM_SHORT_NAME :: IORef (String)
    , vALA_SHORT_NAME :: IORef (String)
    , lISP_SHORT_NAME :: IORef (String)
    , rKT_SHORT_NAME :: IORef (String)
    , sCM_SHORT_NAME :: IORef (String)
    , aS_SHORT_NAME :: IORef (String)
    , oBX_SHORT_NAME :: IORef (String)
    , sCALA_SHORT_NAME :: IORef (String)
    , gROOVY_SHORT_NAME :: IORef (String)
    , jL_SHORT_NAME :: IORef (String)
    , tCL_SHORT_NAME :: IORef (String)
    , wREN_SHORT_NAME :: IORef (String)
    , jANET_SHORT_NAME :: IORef (String)
    , gR_SHORT_NAME :: IORef (String)
    , eLM_SHORT_NAME :: IORef (String)
    , uNCRYPTED_EXTENSION :: IORef (String)
    , eNCRYPTED_EXTENSION :: IORef (String)
    }

instance JavaNull CommonDataFileStrings where
    javaNull = javaNullRecord "CommonDataFileStrings"

instance JavaEquals CommonDataFileStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CommonDataFileStrings where
    (==) = jrecordEquals

instance JavaObjectClass CommonDataFileStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.io.file.CommonDataFileStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "xML" CommonDataFileStrings a where
    jfieldOf object = object.xML

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_XML" CommonDataFileStrings a where
    jfieldOf object = object._XML

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jSON" CommonDataFileStrings a where
    jfieldOf object = object.jSON

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_JSON" CommonDataFileStrings a where
    jfieldOf object = object._JSON

instance (a ~ (String)) => JavaFieldOf.JFieldOf "xSL" CommonDataFileStrings a where
    jfieldOf object = object.xSL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_XSL" CommonDataFileStrings a where
    jfieldOf object = object._XSL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jAVA" CommonDataFileStrings a where
    jfieldOf object = object.jAVA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_JAVA" CommonDataFileStrings a where
    jfieldOf object = object._JAVA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kT" CommonDataFileStrings a where
    jfieldOf object = object.kT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_KT" CommonDataFileStrings a where
    jfieldOf object = object._KT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tS" CommonDataFileStrings a where
    jfieldOf object = object.tS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_TS" CommonDataFileStrings a where
    jfieldOf object = object._TS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jS" CommonDataFileStrings a where
    jfieldOf object = object.jS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_JS" CommonDataFileStrings a where
    jfieldOf object = object._JS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cPP" CommonDataFileStrings a where
    jfieldOf object = object.cPP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_CPP" CommonDataFileStrings a where
    jfieldOf object = object._CPP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "h" CommonDataFileStrings a where
    jfieldOf object = object.h

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_H" CommonDataFileStrings a where
    jfieldOf object = object._H

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pY" CommonDataFileStrings a where
    jfieldOf object = object.pY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_PY" CommonDataFileStrings a where
    jfieldOf object = object._PY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gO" CommonDataFileStrings a where
    jfieldOf object = object.gO

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_GO" CommonDataFileStrings a where
    jfieldOf object = object._GO

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cS" CommonDataFileStrings a where
    jfieldOf object = object.cS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_CS" CommonDataFileStrings a where
    jfieldOf object = object._CS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDB" CommonDataFileStrings a where
    jfieldOf object = object.aDB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ADB" CommonDataFileStrings a where
    jfieldOf object = object._ADB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDS" CommonDataFileStrings a where
    jfieldOf object = object.aDS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ADS" CommonDataFileStrings a where
    jfieldOf object = object._ADS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDA" CommonDataFileStrings a where
    jfieldOf object = object.aDA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ADA" CommonDataFileStrings a where
    jfieldOf object = object._ADA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rUST" CommonDataFileStrings a where
    jfieldOf object = object.rUST

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_RUST" CommonDataFileStrings a where
    jfieldOf object = object._RUST

instance (a ~ (String)) => JavaFieldOf.JFieldOf "c" CommonDataFileStrings a where
    jfieldOf object = object.c

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_C" CommonDataFileStrings a where
    jfieldOf object = object._C

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cSHARP" CommonDataFileStrings a where
    jfieldOf object = object.cSHARP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_CSHARP" CommonDataFileStrings a where
    jfieldOf object = object._CSHARP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eRL" CommonDataFileStrings a where
    jfieldOf object = object.eRL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ERL" CommonDataFileStrings a where
    jfieldOf object = object._ERL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hS" CommonDataFileStrings a where
    jfieldOf object = object.hS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_HS" CommonDataFileStrings a where
    jfieldOf object = object._HS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hX" CommonDataFileStrings a where
    jfieldOf object = object.hX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_HX" CommonDataFileStrings a where
    jfieldOf object = object._HX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lUA" CommonDataFileStrings a where
    jfieldOf object = object.lUA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_LUA" CommonDataFileStrings a where
    jfieldOf object = object._LUA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pAS" CommonDataFileStrings a where
    jfieldOf object = object.pAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_PAS" CommonDataFileStrings a where
    jfieldOf object = object._PAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mL" CommonDataFileStrings a where
    jfieldOf object = object.mL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ML" CommonDataFileStrings a where
    jfieldOf object = object._ML

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pL" CommonDataFileStrings a where
    jfieldOf object = object.pL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_PL" CommonDataFileStrings a where
    jfieldOf object = object._PL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rB" CommonDataFileStrings a where
    jfieldOf object = object.rB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_RB" CommonDataFileStrings a where
    jfieldOf object = object._RB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "zIG" CommonDataFileStrings a where
    jfieldOf object = object.zIG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ZIG" CommonDataFileStrings a where
    jfieldOf object = object._ZIG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pM" CommonDataFileStrings a where
    jfieldOf object = object.pM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_PM" CommonDataFileStrings a where
    jfieldOf object = object._PM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kTS" CommonDataFileStrings a where
    jfieldOf object = object.kTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_KTS" CommonDataFileStrings a where
    jfieldOf object = object._KTS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cBL" CommonDataFileStrings a where
    jfieldOf object = object.cBL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_CBL" CommonDataFileStrings a where
    jfieldOf object = object._CBL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOB" CommonDataFileStrings a where
    jfieldOf object = object.cOB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_COB" CommonDataFileStrings a where
    jfieldOf object = object._COB

instance (a ~ (String)) => JavaFieldOf.JFieldOf "f90" CommonDataFileStrings a where
    jfieldOf object = object.f90

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_F90" CommonDataFileStrings a where
    jfieldOf object = object._F90

instance (a ~ (String)) => JavaFieldOf.JFieldOf "f" CommonDataFileStrings a where
    jfieldOf object = object.f

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_F" CommonDataFileStrings a where
    jfieldOf object = object._F

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dART" CommonDataFileStrings a where
    jfieldOf object = object.dART

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_DART" CommonDataFileStrings a where
    jfieldOf object = object._DART

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eX" CommonDataFileStrings a where
    jfieldOf object = object.eX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_EX" CommonDataFileStrings a where
    jfieldOf object = object._EX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eXS" CommonDataFileStrings a where
    jfieldOf object = object.eXS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_EXS" CommonDataFileStrings a where
    jfieldOf object = object._EXS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "m" CommonDataFileStrings a where
    jfieldOf object = object.m

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_M" CommonDataFileStrings a where
    jfieldOf object = object._M

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sWIFT" CommonDataFileStrings a where
    jfieldOf object = object.sWIFT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_SWIFT" CommonDataFileStrings a where
    jfieldOf object = object._SWIFT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aSM" CommonDataFileStrings a where
    jfieldOf object = object.aSM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ASM" CommonDataFileStrings a where
    jfieldOf object = object._ASM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "s" CommonDataFileStrings a where
    jfieldOf object = object.s

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_S" CommonDataFileStrings a where
    jfieldOf object = object._S

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nIM" CommonDataFileStrings a where
    jfieldOf object = object.nIM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_NIM" CommonDataFileStrings a where
    jfieldOf object = object._NIM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vALA" CommonDataFileStrings a where
    jfieldOf object = object.vALA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_VALA" CommonDataFileStrings a where
    jfieldOf object = object._VALA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lISP" CommonDataFileStrings a where
    jfieldOf object = object.lISP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_LISP" CommonDataFileStrings a where
    jfieldOf object = object._LISP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rKT" CommonDataFileStrings a where
    jfieldOf object = object.rKT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_RKT" CommonDataFileStrings a where
    jfieldOf object = object._RKT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCM" CommonDataFileStrings a where
    jfieldOf object = object.sCM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_SCM" CommonDataFileStrings a where
    jfieldOf object = object._SCM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aS" CommonDataFileStrings a where
    jfieldOf object = object.aS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_AS" CommonDataFileStrings a where
    jfieldOf object = object._AS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBX" CommonDataFileStrings a where
    jfieldOf object = object.oBX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_OBX" CommonDataFileStrings a where
    jfieldOf object = object._OBX

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCALA" CommonDataFileStrings a where
    jfieldOf object = object.sCALA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_SCALA" CommonDataFileStrings a where
    jfieldOf object = object._SCALA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gROOVY" CommonDataFileStrings a where
    jfieldOf object = object.gROOVY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_GROOVY" CommonDataFileStrings a where
    jfieldOf object = object._GROOVY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jL" CommonDataFileStrings a where
    jfieldOf object = object.jL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_JL" CommonDataFileStrings a where
    jfieldOf object = object._JL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tCL" CommonDataFileStrings a where
    jfieldOf object = object.tCL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_TCL" CommonDataFileStrings a where
    jfieldOf object = object._TCL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wREN" CommonDataFileStrings a where
    jfieldOf object = object.wREN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_WREN" CommonDataFileStrings a where
    jfieldOf object = object._WREN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jANET" CommonDataFileStrings a where
    jfieldOf object = object.jANET

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_JANET" CommonDataFileStrings a where
    jfieldOf object = object._JANET

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gR" CommonDataFileStrings a where
    jfieldOf object = object.gR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_GR" CommonDataFileStrings a where
    jfieldOf object = object._GR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eLM" CommonDataFileStrings a where
    jfieldOf object = object.eLM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_ELM" CommonDataFileStrings a where
    jfieldOf object = object._ELM

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kOTLIN" CommonDataFileStrings a where
    jfieldOf object = object.kOTLIN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tYPESCRIPT" CommonDataFileStrings a where
    jfieldOf object = object.tYPESCRIPT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jAVASCRIPT" CommonDataFileStrings a where
    jfieldOf object = object.jAVASCRIPT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "c_PLUS_PLUS" CommonDataFileStrings a where
    jfieldOf object = object.c_PLUS_PLUS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pYTHON" CommonDataFileStrings a where
    jfieldOf object = object.pYTHON

instance (a ~ (String)) => JavaFieldOf.JFieldOf "c_SHARP" CommonDataFileStrings a where
    jfieldOf object = object.c_SHARP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rUST_NAME" CommonDataFileStrings a where
    jfieldOf object = object.rUST_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rUBY" CommonDataFileStrings a where
    jfieldOf object = object.rUBY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pERL" CommonDataFileStrings a where
    jfieldOf object = object.pERL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_PASCAL" CommonDataFileStrings a where
    jfieldOf object = object.oBJECT_PASCAL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oCAML" CommonDataFileStrings a where
    jfieldOf object = object.oCAML

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hASKELL" CommonDataFileStrings a where
    jfieldOf object = object.hASKELL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hAXE" CommonDataFileStrings a where
    jfieldOf object = object.hAXE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eRLANG" CommonDataFileStrings a where
    jfieldOf object = object.eRLANG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOBOL" CommonDataFileStrings a where
    jfieldOf object = object.cOBOL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fORTRAN" CommonDataFileStrings a where
    jfieldOf object = object.fORTRAN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eLIXIR" CommonDataFileStrings a where
    jfieldOf object = object.eLIXIR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECTIVE_C" CommonDataFileStrings a where
    jfieldOf object = object.oBJECTIVE_C

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rACKET" CommonDataFileStrings a where
    jfieldOf object = object.rACKET

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCHEME" CommonDataFileStrings a where
    jfieldOf object = object.sCHEME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aCTIONSCRIPT" CommonDataFileStrings a where
    jfieldOf object = object.aCTIONSCRIPT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBERON_PLUS" CommonDataFileStrings a where
    jfieldOf object = object.oBERON_PLUS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jULIA" CommonDataFileStrings a where
    jfieldOf object = object.jULIA

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gRAIN" CommonDataFileStrings a where
    jfieldOf object = object.gRAIN

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cPLUSPLUS" CommonDataFileStrings a where
    jfieldOf object = object.cPLUSPLUS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gOLANG" CommonDataFileStrings a where
    jfieldOf object = object.gOLANG

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cSHARP_ALIAS" CommonDataFileStrings a where
    jfieldOf object = object.cSHARP_ALIAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "c23" CommonDataFileStrings a where
    jfieldOf object = object.c23

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pASCAL" CommonDataFileStrings a where
    jfieldOf object = object.pASCAL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECT_PASCAL_ALIAS" CommonDataFileStrings a where
    jfieldOf object = object.oBJECT_PASCAL_ALIAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJC" CommonDataFileStrings a where
    jfieldOf object = object.oBJC

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJECTIVE_C_ALIAS" CommonDataFileStrings a where
    jfieldOf object = object.oBJECTIVE_C_ALIAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aSSEMBLY" CommonDataFileStrings a where
    jfieldOf object = object.aSSEMBLY

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cOMMON_LISP" CommonDataFileStrings a where
    jfieldOf object = object.cOMMON_LISP

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBERON" CommonDataFileStrings a where
    jfieldOf object = object.oBERON

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBERON_PLUS_ALIAS" CommonDataFileStrings a where
    jfieldOf object = object.oBERON_PLUS_ALIAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "kT_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.kT_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tS_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.tS_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jS_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.jS_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cPP_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.cPP_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pY_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.pY_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gO_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.gO_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cS_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.cS_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aDA_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.aDA_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rUST_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.rUST_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lUA_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.lUA_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "c_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.c_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "zIG_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.zIG_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rB_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.rB_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pL_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.pL_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pAS_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.pAS_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mL_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.mL_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hS_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.hS_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hX_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.hX_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eRL_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.eRL_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cBL_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.cBL_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "f90_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.f90_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "dART_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.dART_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eX_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.eX_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJC_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.oBJC_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sWIFT_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.sWIFT_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aSM_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.aSM_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "nIM_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.nIM_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "vALA_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.vALA_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lISP_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.lISP_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "rKT_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.rKT_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCM_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.sCM_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aS_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.aS_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBX_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.oBX_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCALA_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.sCALA_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gROOVY_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.gROOVY_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jL_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.jL_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "tCL_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.tCL_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "wREN_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.wREN_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "jANET_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.jANET_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gR_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.gR_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eLM_SHORT_NAME" CommonDataFileStrings a where
    jfieldOf object = object.eLM_SHORT_NAME

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uNCRYPTED_EXTENSION" CommonDataFileStrings a where
    jfieldOf object = object.uNCRYPTED_EXTENSION

instance (a ~ (String)) => JavaFieldOf.JFieldOf "eNCRYPTED_EXTENSION" CommonDataFileStrings a where
    jfieldOf object = object.eNCRYPTED_EXTENSION

instance_ :: CommonDataFileStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CommonDataFileStrings
newRecord_ = do
    header_ <- newJavaHeader
    xML <- newIORef ""
    _XML <- newIORef ""
    jSON <- newIORef ""
    _JSON <- newIORef ""
    xSL <- newIORef ""
    _XSL <- newIORef ""
    jAVA <- newIORef ""
    _JAVA <- newIORef ""
    kT <- newIORef ""
    _KT <- newIORef ""
    tS <- newIORef ""
    _TS <- newIORef ""
    jS <- newIORef ""
    _JS <- newIORef ""
    cPP <- newIORef ""
    _CPP <- newIORef ""
    h <- newIORef ""
    _H <- newIORef ""
    pY <- newIORef ""
    _PY <- newIORef ""
    gO <- newIORef ""
    _GO <- newIORef ""
    cS <- newIORef ""
    _CS <- newIORef ""
    aDB <- newIORef ""
    _ADB <- newIORef ""
    aDS <- newIORef ""
    _ADS <- newIORef ""
    aDA <- newIORef ""
    _ADA <- newIORef ""
    rUST <- newIORef ""
    _RUST <- newIORef ""
    c <- newIORef ""
    _C <- newIORef ""
    cSHARP <- newIORef ""
    _CSHARP <- newIORef ""
    eRL <- newIORef ""
    _ERL <- newIORef ""
    hS <- newIORef ""
    _HS <- newIORef ""
    hX <- newIORef ""
    _HX <- newIORef ""
    lUA <- newIORef ""
    _LUA <- newIORef ""
    pAS <- newIORef ""
    _PAS <- newIORef ""
    mL <- newIORef ""
    _ML <- newIORef ""
    pL <- newIORef ""
    _PL <- newIORef ""
    rB <- newIORef ""
    _RB <- newIORef ""
    zIG <- newIORef ""
    _ZIG <- newIORef ""
    pM <- newIORef ""
    _PM <- newIORef ""
    kTS <- newIORef ""
    _KTS <- newIORef ""
    cBL <- newIORef ""
    _CBL <- newIORef ""
    cOB <- newIORef ""
    _COB <- newIORef ""
    f90 <- newIORef ""
    _F90 <- newIORef ""
    f <- newIORef ""
    _F <- newIORef ""
    dART <- newIORef ""
    _DART <- newIORef ""
    eX <- newIORef ""
    _EX <- newIORef ""
    eXS <- newIORef ""
    _EXS <- newIORef ""
    m <- newIORef ""
    _M <- newIORef ""
    sWIFT <- newIORef ""
    _SWIFT <- newIORef ""
    aSM <- newIORef ""
    _ASM <- newIORef ""
    s <- newIORef ""
    _S <- newIORef ""
    nIM <- newIORef ""
    _NIM <- newIORef ""
    vALA <- newIORef ""
    _VALA <- newIORef ""
    lISP <- newIORef ""
    _LISP <- newIORef ""
    rKT <- newIORef ""
    _RKT <- newIORef ""
    sCM <- newIORef ""
    _SCM <- newIORef ""
    aS <- newIORef ""
    _AS <- newIORef ""
    oBX <- newIORef ""
    _OBX <- newIORef ""
    sCALA <- newIORef ""
    _SCALA <- newIORef ""
    gROOVY <- newIORef ""
    _GROOVY <- newIORef ""
    jL <- newIORef ""
    _JL <- newIORef ""
    tCL <- newIORef ""
    _TCL <- newIORef ""
    wREN <- newIORef ""
    _WREN <- newIORef ""
    jANET <- newIORef ""
    _JANET <- newIORef ""
    gR <- newIORef ""
    _GR <- newIORef ""
    eLM <- newIORef ""
    _ELM <- newIORef ""
    kOTLIN <- newIORef ""
    tYPESCRIPT <- newIORef ""
    jAVASCRIPT <- newIORef ""
    c_PLUS_PLUS <- newIORef ""
    pYTHON <- newIORef ""
    c_SHARP <- newIORef ""
    rUST_NAME <- newIORef ""
    rUBY <- newIORef ""
    pERL <- newIORef ""
    oBJECT_PASCAL <- newIORef ""
    oCAML <- newIORef ""
    hASKELL <- newIORef ""
    hAXE <- newIORef ""
    eRLANG <- newIORef ""
    cOBOL <- newIORef ""
    fORTRAN <- newIORef ""
    eLIXIR <- newIORef ""
    oBJECTIVE_C <- newIORef ""
    rACKET <- newIORef ""
    sCHEME <- newIORef ""
    aCTIONSCRIPT <- newIORef ""
    oBERON_PLUS <- newIORef ""
    jULIA <- newIORef ""
    gRAIN <- newIORef ""
    cPLUSPLUS <- newIORef ""
    gOLANG <- newIORef ""
    cSHARP_ALIAS <- newIORef ""
    c23 <- newIORef ""
    pASCAL <- newIORef ""
    oBJECT_PASCAL_ALIAS <- newIORef ""
    oBJC <- newIORef ""
    oBJECTIVE_C_ALIAS <- newIORef ""
    aSSEMBLY <- newIORef ""
    cOMMON_LISP <- newIORef ""
    oBERON <- newIORef ""
    oBERON_PLUS_ALIAS <- newIORef ""
    kT_SHORT_NAME <- newIORef ""
    tS_SHORT_NAME <- newIORef ""
    jS_SHORT_NAME <- newIORef ""
    cPP_SHORT_NAME <- newIORef ""
    pY_SHORT_NAME <- newIORef ""
    gO_SHORT_NAME <- newIORef ""
    cS_SHORT_NAME <- newIORef ""
    aDA_SHORT_NAME <- newIORef ""
    rUST_SHORT_NAME <- newIORef ""
    lUA_SHORT_NAME <- newIORef ""
    c_SHORT_NAME <- newIORef ""
    zIG_SHORT_NAME <- newIORef ""
    rB_SHORT_NAME <- newIORef ""
    pL_SHORT_NAME <- newIORef ""
    pAS_SHORT_NAME <- newIORef ""
    mL_SHORT_NAME <- newIORef ""
    hS_SHORT_NAME <- newIORef ""
    hX_SHORT_NAME <- newIORef ""
    eRL_SHORT_NAME <- newIORef ""
    cBL_SHORT_NAME <- newIORef ""
    f90_SHORT_NAME <- newIORef ""
    dART_SHORT_NAME <- newIORef ""
    eX_SHORT_NAME <- newIORef ""
    oBJC_SHORT_NAME <- newIORef ""
    sWIFT_SHORT_NAME <- newIORef ""
    aSM_SHORT_NAME <- newIORef ""
    nIM_SHORT_NAME <- newIORef ""
    vALA_SHORT_NAME <- newIORef ""
    lISP_SHORT_NAME <- newIORef ""
    rKT_SHORT_NAME <- newIORef ""
    sCM_SHORT_NAME <- newIORef ""
    aS_SHORT_NAME <- newIORef ""
    oBX_SHORT_NAME <- newIORef ""
    sCALA_SHORT_NAME <- newIORef ""
    gROOVY_SHORT_NAME <- newIORef ""
    jL_SHORT_NAME <- newIORef ""
    tCL_SHORT_NAME <- newIORef ""
    wREN_SHORT_NAME <- newIORef ""
    jANET_SHORT_NAME <- newIORef ""
    gR_SHORT_NAME <- newIORef ""
    eLM_SHORT_NAME <- newIORef ""
    uNCRYPTED_EXTENSION <- newIORef ""
    eNCRYPTED_EXTENSION <- newIORef ""
    let this = CommonDataFileStrings header_ xML _XML jSON _JSON xSL _XSL jAVA _JAVA kT _KT tS _TS jS _JS cPP _CPP h _H pY _PY gO _GO cS _CS aDB _ADB aDS _ADS aDA _ADA rUST _RUST c _C cSHARP _CSHARP eRL _ERL hS _HS hX _HX lUA _LUA pAS _PAS mL _ML pL _PL rB _RB zIG _ZIG pM _PM kTS _KTS cBL _CBL cOB _COB f90 _F90 f _F dART _DART eX _EX eXS _EXS m _M sWIFT _SWIFT aSM _ASM s _S nIM _NIM vALA _VALA lISP _LISP rKT _RKT sCM _SCM aS _AS oBX _OBX sCALA _SCALA gROOVY _GROOVY jL _JL tCL _TCL wREN _WREN jANET _JANET gR _GR eLM _ELM kOTLIN tYPESCRIPT jAVASCRIPT c_PLUS_PLUS pYTHON c_SHARP rUST_NAME rUBY pERL oBJECT_PASCAL oCAML hASKELL hAXE eRLANG cOBOL fORTRAN eLIXIR oBJECTIVE_C rACKET sCHEME aCTIONSCRIPT oBERON_PLUS jULIA gRAIN cPLUSPLUS gOLANG cSHARP_ALIAS c23 pASCAL oBJECT_PASCAL_ALIAS oBJC oBJECTIVE_C_ALIAS aSSEMBLY cOMMON_LISP oBERON oBERON_PLUS_ALIAS kT_SHORT_NAME tS_SHORT_NAME jS_SHORT_NAME cPP_SHORT_NAME pY_SHORT_NAME gO_SHORT_NAME cS_SHORT_NAME aDA_SHORT_NAME rUST_SHORT_NAME lUA_SHORT_NAME c_SHORT_NAME zIG_SHORT_NAME rB_SHORT_NAME pL_SHORT_NAME pAS_SHORT_NAME mL_SHORT_NAME hS_SHORT_NAME hX_SHORT_NAME eRL_SHORT_NAME cBL_SHORT_NAME f90_SHORT_NAME dART_SHORT_NAME eX_SHORT_NAME oBJC_SHORT_NAME sWIFT_SHORT_NAME aSM_SHORT_NAME nIM_SHORT_NAME vALA_SHORT_NAME lISP_SHORT_NAME rKT_SHORT_NAME sCM_SHORT_NAME aS_SHORT_NAME oBX_SHORT_NAME sCALA_SHORT_NAME gROOVY_SHORT_NAME jL_SHORT_NAME tCL_SHORT_NAME wREN_SHORT_NAME jANET_SHORT_NAME gR_SHORT_NAME eLM_SHORT_NAME uNCRYPTED_EXTENSION eNCRYPTED_EXTENSION
    jregisterLevel header_ this
    pure this

initFields_ :: CommonDataFileStrings -> IO ()
initFields_ this = do
    jset this.xML ("xml")
    jset this._XML (".xml")
    jset this.jSON ("json")
    jset this._JSON (".json")
    jset this.xSL ("xsl")
    jset this._XSL (".xsl")
    jset this.jAVA ("java")
    jset this._JAVA (".java")
    jset this.kT ("kt")
    jset this._KT (".kt")
    jset this.tS ("ts")
    jset this._TS (".ts")
    jset this.jS ("js")
    jset this._JS (".js")
    jset this.cPP ("cpp")
    jset this._CPP (".cpp")
    jset this.h ("h")
    jset this._H (".h")
    jset this.pY ("py")
    jset this._PY (".py")
    jset this.gO ("go")
    jset this._GO (".go")
    jset this.cS ("cs")
    jset this._CS (".cs")
    jset this.aDB ("adb")
    jset this._ADB (".adb")
    jset this.aDS ("ads")
    jset this._ADS (".ads")
    jset this.aDA ("ada")
    jset this._ADA (".ada")
    jset this.rUST ("rs")
    jset this._RUST (".rs")
    jset this.c ("c")
    jset this._C (".c")
    jset this.cSHARP ("cs")
    jset this._CSHARP (".cs")
    jset this.eRL ("erl")
    jset this._ERL (".erl")
    jset this.hS ("hs")
    jset this._HS (".hs")
    jset this.hX ("hx")
    jset this._HX (".hx")
    jset this.lUA ("lua")
    jset this._LUA (".lua")
    jset this.pAS ("pas")
    jset this._PAS (".pas")
    jset this.mL ("ml")
    jset this._ML (".ml")
    jset this.pL ("pl")
    jset this._PL (".pl")
    jset this.rB ("rb")
    jset this._RB (".rb")
    jset this.zIG ("zig")
    jset this._ZIG (".zig")
    jset this.pM ("pm")
    jset this._PM (".pm")
    jset this.kTS ("kts")
    jset this._KTS (".kts")
    jset this.cBL ("cbl")
    jset this._CBL (".cbl")
    jset this.cOB ("cob")
    jset this._COB (".cob")
    jset this.f90 ("f90")
    jset this._F90 (".f90")
    jset this.f ("f")
    jset this._F (".f")
    jset this.dART ("dart")
    jset this._DART (".dart")
    jset this.eX ("ex")
    jset this._EX (".ex")
    jset this.eXS ("exs")
    jset this._EXS (".exs")
    jset this.m ("m")
    jset this._M (".m")
    jset this.sWIFT ("swift")
    jset this._SWIFT (".swift")
    jset this.aSM ("asm")
    jset this._ASM (".asm")
    jset this.s ("s")
    jset this._S (".s")
    jset this.nIM ("nim")
    jset this._NIM (".nim")
    jset this.vALA ("vala")
    jset this._VALA (".vala")
    jset this.lISP ("lisp")
    jset this._LISP (".lisp")
    jset this.rKT ("rkt")
    jset this._RKT (".rkt")
    jset this.sCM ("scm")
    jset this._SCM (".scm")
    jset this.aS ("as")
    jset this._AS (".as")
    jset this.oBX ("obx")
    jset this._OBX (".obx")
    jset this.sCALA ("scala")
    jset this._SCALA (".scala")
    jset this.gROOVY ("groovy")
    jset this._GROOVY (".groovy")
    jset this.jL ("jl")
    jset this._JL (".jl")
    jset this.tCL ("tcl")
    jset this._TCL (".tcl")
    jset this.wREN ("wren")
    jset this._WREN (".wren")
    jset this.jANET ("janet")
    jset this._JANET (".janet")
    jset this.gR ("gr")
    jset this._GR (".gr")
    jset this.eLM ("elm")
    jset this._ELM (".elm")
    jset this.kOTLIN ("kotlin")
    jset this.tYPESCRIPT ("typescript")
    jset this.jAVASCRIPT ("javascript")
    jset this.c_PLUS_PLUS ("c++")
    jset this.pYTHON ("python")
    jset this.c_SHARP ("c#")
    jset this.rUST_NAME ("rust")
    jset this.rUBY ("ruby")
    jset this.pERL ("perl")
    jset this.oBJECT_PASCAL ("objectpascal")
    jset this.oCAML ("ocaml")
    jset this.hASKELL ("haskell")
    jset this.hAXE ("haxe")
    jset this.eRLANG ("erlang")
    jset this.cOBOL ("cobol")
    jset this.fORTRAN ("fortran")
    jset this.eLIXIR ("elixir")
    jset this.oBJECTIVE_C ("objective-c")
    jset this.rACKET ("racket")
    jset this.sCHEME ("scheme")
    jset this.aCTIONSCRIPT ("actionscript")
    jset this.oBERON_PLUS ("oberon+")
    jset this.jULIA ("julia")
    jset this.gRAIN ("grain")
    jset this.cPLUSPLUS ("cplusplus")
    jset this.gOLANG ("golang")
    jset this.cSHARP_ALIAS ("csharp")
    jset this.c23 ("c23")
    jset this.pASCAL ("pascal")
    jset this.oBJECT_PASCAL_ALIAS ("object pascal")
    jset this.oBJC ("objc")
    jset this.oBJECTIVE_C_ALIAS ("objectivec")
    jset this.aSSEMBLY ("assembly")
    jset this.cOMMON_LISP ("common lisp")
    jset this.oBERON ("oberon")
    jset this.oBERON_PLUS_ALIAS ("oberonplus")
    jset this.kT_SHORT_NAME ("Kt")
    jset this.tS_SHORT_NAME ("Ts")
    jset this.jS_SHORT_NAME ("Js")
    jset this.cPP_SHORT_NAME ("Cpp")
    jset this.pY_SHORT_NAME ("Py")
    jset this.gO_SHORT_NAME ("Go")
    jset this.cS_SHORT_NAME ("Cs")
    jset this.aDA_SHORT_NAME ("Ada")
    jset this.rUST_SHORT_NAME ("Rust")
    jset this.lUA_SHORT_NAME ("Lua")
    jset this.c_SHORT_NAME ("C")
    jset this.zIG_SHORT_NAME ("Zig")
    jset this.rB_SHORT_NAME ("Rb")
    jset this.pL_SHORT_NAME ("Pl")
    jset this.pAS_SHORT_NAME ("Pas")
    jset this.mL_SHORT_NAME ("Ml")
    jset this.hS_SHORT_NAME ("Hs")
    jset this.hX_SHORT_NAME ("Hx")
    jset this.eRL_SHORT_NAME ("Erl")
    jset this.cBL_SHORT_NAME ("Cbl")
    jset this.f90_SHORT_NAME ("F90")
    jset this.dART_SHORT_NAME ("Dart")
    jset this.eX_SHORT_NAME ("Ex")
    jset this.oBJC_SHORT_NAME ("ObjC")
    jset this.sWIFT_SHORT_NAME ("Swift")
    jset this.aSM_SHORT_NAME ("Asm")
    jset this.nIM_SHORT_NAME ("Nim")
    jset this.vALA_SHORT_NAME ("Vala")
    jset this.lISP_SHORT_NAME ("Lisp")
    jset this.rKT_SHORT_NAME ("Rkt")
    jset this.sCM_SHORT_NAME ("Scm")
    jset this.aS_SHORT_NAME ("As")
    jset this.oBX_SHORT_NAME ("Obx")
    jset this.sCALA_SHORT_NAME ("Scala")
    jset this.gROOVY_SHORT_NAME ("Groovy")
    jset this.jL_SHORT_NAME ("Jl")
    jset this.tCL_SHORT_NAME ("Tcl")
    jset this.wREN_SHORT_NAME ("Wren")
    jset this.jANET_SHORT_NAME ("Janet")
    jset this.gR_SHORT_NAME ("Gr")
    jset this.eLM_SHORT_NAME ("Elm")
    jset this.uNCRYPTED_EXTENSION ((jget (this).xML))
    jset this.eNCRYPTED_EXTENSION ("abd")
    pure ()

new_ :: IO CommonDataFileStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CommonDataFileStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (CommonDataFileStrings)
getInstance = do
        jpure (CommonDataFileStrings.instance_)


