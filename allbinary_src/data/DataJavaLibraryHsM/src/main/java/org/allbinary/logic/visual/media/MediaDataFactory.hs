{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
--
-- AllBinary Open License Version 1
-- Copyright (c) 2011 AllBinary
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
-- package org.allbinary.logic.visual.media
module MediaDataFactory where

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
import qualified MediaData -- same package or java.lang

default (Int, Int64, Double)

data MediaDataFactory = MediaDataFactory
    { header_ :: JavaHeader
    , aVI :: IORef (MediaData.MediaData)
    , bMP :: IORef (MediaData.MediaData)
    , cEL :: IORef (MediaData.MediaData)
    , fITS :: IORef (MediaData.MediaData)
    , fLI :: IORef (MediaData.MediaData)
    , gBR :: IORef (MediaData.MediaData)
    , gIF :: IORef (MediaData.MediaData)
    , gIH :: IORef (MediaData.MediaData)
    , jPG :: IORef (MediaData.MediaData)
    , pIX :: IORef (MediaData.MediaData)
    , pNG :: IORef (MediaData.MediaData)
    , pNM :: IORef (MediaData.MediaData)
    , pSD :: IORef (MediaData.MediaData)
    , pSP :: IORef (MediaData.MediaData)
    , pS :: IORef (MediaData.MediaData)
    , sGI :: IORef (MediaData.MediaData)
    , sWF :: IORef (MediaData.MediaData)
    , tGA :: IORef (MediaData.MediaData)
    , tIFF :: IORef (MediaData.MediaData)
    , wMF :: IORef (MediaData.MediaData)
    }

instance JavaNull MediaDataFactory where
    javaNull = javaNullRecord "MediaDataFactory"

instance JavaEquals MediaDataFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq MediaDataFactory where
    (==) = jrecordEquals

instance JavaObjectClass MediaDataFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.media.MediaDataFactory"

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "aVI" MediaDataFactory a where
    jfieldOf object = object.aVI

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "bMP" MediaDataFactory a where
    jfieldOf object = object.bMP

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "cEL" MediaDataFactory a where
    jfieldOf object = object.cEL

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "fITS" MediaDataFactory a where
    jfieldOf object = object.fITS

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "fLI" MediaDataFactory a where
    jfieldOf object = object.fLI

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "gBR" MediaDataFactory a where
    jfieldOf object = object.gBR

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "gIF" MediaDataFactory a where
    jfieldOf object = object.gIF

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "gIH" MediaDataFactory a where
    jfieldOf object = object.gIH

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "jPG" MediaDataFactory a where
    jfieldOf object = object.jPG

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "pIX" MediaDataFactory a where
    jfieldOf object = object.pIX

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "pNG" MediaDataFactory a where
    jfieldOf object = object.pNG

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "pNM" MediaDataFactory a where
    jfieldOf object = object.pNM

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "pSD" MediaDataFactory a where
    jfieldOf object = object.pSD

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "pSP" MediaDataFactory a where
    jfieldOf object = object.pSP

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "pS" MediaDataFactory a where
    jfieldOf object = object.pS

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "sGI" MediaDataFactory a where
    jfieldOf object = object.sGI

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "sWF" MediaDataFactory a where
    jfieldOf object = object.sWF

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "tGA" MediaDataFactory a where
    jfieldOf object = object.tGA

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "tIFF" MediaDataFactory a where
    jfieldOf object = object.tIFF

instance (a ~ (MediaData.MediaData)) => JavaFieldOf.JFieldOf "wMF" MediaDataFactory a where
    jfieldOf object = object.wMF

instance_ :: MediaDataFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO MediaDataFactory
newRecord_ = do
    header_ <- newJavaHeader
    aVI <- newIORef javaNull
    bMP <- newIORef javaNull
    cEL <- newIORef javaNull
    fITS <- newIORef javaNull
    fLI <- newIORef javaNull
    gBR <- newIORef javaNull
    gIF <- newIORef javaNull
    gIH <- newIORef javaNull
    jPG <- newIORef javaNull
    pIX <- newIORef javaNull
    pNG <- newIORef javaNull
    pNM <- newIORef javaNull
    pSD <- newIORef javaNull
    pSP <- newIORef javaNull
    pS <- newIORef javaNull
    sGI <- newIORef javaNull
    sWF <- newIORef javaNull
    tGA <- newIORef javaNull
    tIFF <- newIORef javaNull
    wMF <- newIORef javaNull
    let this = MediaDataFactory header_ aVI bMP cEL fITS fLI gBR gIF gIH jPG pIX pNG pNM pSD pSP pS sGI sWF tGA tIFF wMF
    jregisterLevel header_ this
    pure this

initFields_ :: MediaDataFactory -> IO ()
initFields_ this = do
    jset this.aVI =<< (MediaData.new_1 "avi")
    jset this.bMP =<< (MediaData.new_1 "bmp")
    jset this.cEL =<< (MediaData.new_1 "cel")
    jset this.fITS =<< (MediaData.new_1 "fits")
    jset this.fLI =<< (MediaData.new_1 "fli")
    jset this.gBR =<< (MediaData.new_1 "gbr")
    jset this.gIF =<< (MediaData.new_1 "gif")
    jset this.gIH =<< (MediaData.new_1 "gih")
    jset this.jPG =<< (MediaData.new_1 "jpg")
    jset this.pIX =<< (MediaData.new_1 "pix")
    jset this.pNG =<< (MediaData.new_1 "png")
    jset this.pNM =<< (MediaData.new_1 "pnm")
    jset this.pSD =<< (MediaData.new_1 "psd")
    jset this.pSP =<< (MediaData.new_1 "psp")
    jset this.pS =<< (MediaData.new_1 "ps")
    jset this.sGI =<< (MediaData.new_1 "SGI")
    jset this.sWF =<< (MediaData.new_1 "swf")
    jset this.tGA =<< (MediaData.new_1 "tga")
    jset this.tIFF =<< (MediaData.new_1 "tiff")
    jset this.wMF =<< (MediaData.new_1 "wmf")
    pure ()

new_ :: IO MediaDataFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: MediaDataFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (MediaDataFactory)
getInstance = do
        jpure (MediaDataFactory.instance_)


