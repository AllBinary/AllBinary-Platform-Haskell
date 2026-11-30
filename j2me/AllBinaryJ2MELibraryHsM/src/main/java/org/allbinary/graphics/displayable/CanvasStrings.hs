{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package org.allbinary.graphics.displayable
module CanvasStrings where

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
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListUtil -- org.allbinary.util.BasicArrayListUtil

default (Int, Int64, Double)

data CanvasStrings = CanvasStrings
    { header_ :: JavaHeader
    , cONSTRUCTOR :: IORef (String)
    , pAUSE :: IORef (String)
    , uN_PAUSE :: IORef (String)
    , sET_FULL_SCREEN_MODE :: IORef (String)
    , sIZE_CHANGED :: IORef (String)
    , sCALED_IMAGES :: IORef (String)
    , pAINT :: IORef (String)
    , oN_DISPLAY_CHANGE_EVENT :: IORef (String)
    , uPDATE_MEASUREMENT :: IORef (String)
    , fD_WIDTH :: IORef (String)
    , fD_HEIGHT :: IORef (String)
    , eMPTY_CHILD_NAME_LIST :: IORef (BasicArrayList.BasicArrayList)
    , aBOUT :: IORef (String)
    , oPTIONS :: IORef (String)
    , fONT_ATLAS :: IORef (String)
    , oBJ_MODEL :: IORef (String)
    , mD2_MODEL :: IORef (String)
    , _PNG :: IORef (String)
    }

instance JavaNull CanvasStrings where
    javaNull = javaNullRecord "CanvasStrings"

instance JavaEquals CanvasStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CanvasStrings where
    (==) = jrecordEquals

instance JavaObjectClass CanvasStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.displayable.CanvasStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "cONSTRUCTOR" CanvasStrings a where
    jfieldOf object = object.cONSTRUCTOR

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pAUSE" CanvasStrings a where
    jfieldOf object = object.pAUSE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uN_PAUSE" CanvasStrings a where
    jfieldOf object = object.uN_PAUSE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sET_FULL_SCREEN_MODE" CanvasStrings a where
    jfieldOf object = object.sET_FULL_SCREEN_MODE

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sIZE_CHANGED" CanvasStrings a where
    jfieldOf object = object.sIZE_CHANGED

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sCALED_IMAGES" CanvasStrings a where
    jfieldOf object = object.sCALED_IMAGES

instance (a ~ (String)) => JavaFieldOf.JFieldOf "pAINT" CanvasStrings a where
    jfieldOf object = object.pAINT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oN_DISPLAY_CHANGE_EVENT" CanvasStrings a where
    jfieldOf object = object.oN_DISPLAY_CHANGE_EVENT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "uPDATE_MEASUREMENT" CanvasStrings a where
    jfieldOf object = object.uPDATE_MEASUREMENT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fD_WIDTH" CanvasStrings a where
    jfieldOf object = object.fD_WIDTH

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fD_HEIGHT" CanvasStrings a where
    jfieldOf object = object.fD_HEIGHT

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "eMPTY_CHILD_NAME_LIST" CanvasStrings a where
    jfieldOf object = object.eMPTY_CHILD_NAME_LIST

instance (a ~ (String)) => JavaFieldOf.JFieldOf "aBOUT" CanvasStrings a where
    jfieldOf object = object.aBOUT

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oPTIONS" CanvasStrings a where
    jfieldOf object = object.oPTIONS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "fONT_ATLAS" CanvasStrings a where
    jfieldOf object = object.fONT_ATLAS

instance (a ~ (String)) => JavaFieldOf.JFieldOf "oBJ_MODEL" CanvasStrings a where
    jfieldOf object = object.oBJ_MODEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "mD2_MODEL" CanvasStrings a where
    jfieldOf object = object.mD2_MODEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "_PNG" CanvasStrings a where
    jfieldOf object = object._PNG

instance_ :: CanvasStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CanvasStrings
newRecord_ = do
    header_ <- newJavaHeader
    cONSTRUCTOR <- newIORef ""
    pAUSE <- newIORef ""
    uN_PAUSE <- newIORef ""
    sET_FULL_SCREEN_MODE <- newIORef ""
    sIZE_CHANGED <- newIORef ""
    sCALED_IMAGES <- newIORef ""
    pAINT <- newIORef ""
    oN_DISPLAY_CHANGE_EVENT <- newIORef ""
    uPDATE_MEASUREMENT <- newIORef ""
    fD_WIDTH <- newIORef ""
    fD_HEIGHT <- newIORef ""
    eMPTY_CHILD_NAME_LIST <- newIORef javaNull
    aBOUT <- newIORef ""
    oPTIONS <- newIORef ""
    fONT_ATLAS <- newIORef ""
    oBJ_MODEL <- newIORef ""
    mD2_MODEL <- newIORef ""
    _PNG <- newIORef ""
    let this = CanvasStrings header_ cONSTRUCTOR pAUSE uN_PAUSE sET_FULL_SCREEN_MODE sIZE_CHANGED sCALED_IMAGES pAINT oN_DISPLAY_CHANGE_EVENT uPDATE_MEASUREMENT fD_WIDTH fD_HEIGHT eMPTY_CHILD_NAME_LIST aBOUT oPTIONS fONT_ATLAS oBJ_MODEL mD2_MODEL _PNG
    jregisterLevel header_ this
    pure this

initFields_ :: CanvasStrings -> IO ()
initFields_ this = do
    jset this.cONSTRUCTOR ("MyCanvas::MyCanvas")
    jset this.pAUSE ("MyCanvas::pause")
    jset this.uN_PAUSE ("MyCanvas::unPause")
    jset this.sET_FULL_SCREEN_MODE ("setFullScreenMode")
    jset this.sIZE_CHANGED ("sizeChanged")
    jset this.sCALED_IMAGES ("scaledImages")
    jset this.pAINT ("paint")
    jset this.oN_DISPLAY_CHANGE_EVENT ("onDisplayChangeEvent")
    jset this.uPDATE_MEASUREMENT ("updateMeasurement")
    jset this.fD_WIDTH (" font/display width: ")
    jset this.fD_HEIGHT (" font/display height: ")
    jset this.eMPTY_CHILD_NAME_LIST =<< (BasicArrayListUtil.getImmutableInstance ((jio (BasicArrayListUtil.getInstance))))
    jset this.aBOUT ("About")
    jset this.oPTIONS ("Options")
    jset this.fONT_ATLAS ("/font.png")
    jset this.oBJ_MODEL ("_obj")
    jset this.mD2_MODEL ("_md2")
    jset this._PNG (".png")
    pure ()

new_ :: IO CanvasStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CanvasStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (CanvasStrings)
getInstance = do
        jpure (CanvasStrings.instance_)


