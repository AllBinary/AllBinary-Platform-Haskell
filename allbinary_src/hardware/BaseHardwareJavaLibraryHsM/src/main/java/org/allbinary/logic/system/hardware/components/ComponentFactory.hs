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
-- package org.allbinary.logic.system.hardware.components
module ComponentFactory where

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
import qualified Component -- same package or java.lang
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data ComponentFactory = ComponentFactory
    { header_ :: JavaHeader
    , vGA :: IORef (Component.Component)
    , iDE :: IORef (Component.Component)
    , sCSI :: IORef (Component.Component)
    , bRIDGE :: IORef (Component.Component)
    , eTHERNET :: IORef (Component.Component)
    , uSB :: IORef (Component.Component)
    , mULTIMEDIA :: IORef (Component.Component)
    , pCI :: IORef (Component.Component)
    , rAID :: IORef (Component.Component)
    , sMBUS :: IORef (Component.Component)
    , pIC :: IORef (Component.Component)
    , class_ :: IORef (Component.Component)
    , uNKNOWN :: IORef (Component.Component)
    }

instance JavaNull ComponentFactory where
    javaNull = javaNullRecord "ComponentFactory"

instance JavaEquals ComponentFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ComponentFactory where
    (==) = jrecordEquals

instance JavaObjectClass ComponentFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.system.hardware.components.ComponentFactory"

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "vGA" ComponentFactory a where
    jfieldOf object = object.vGA

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "iDE" ComponentFactory a where
    jfieldOf object = object.iDE

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "sCSI" ComponentFactory a where
    jfieldOf object = object.sCSI

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "bRIDGE" ComponentFactory a where
    jfieldOf object = object.bRIDGE

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "eTHERNET" ComponentFactory a where
    jfieldOf object = object.eTHERNET

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "uSB" ComponentFactory a where
    jfieldOf object = object.uSB

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "mULTIMEDIA" ComponentFactory a where
    jfieldOf object = object.mULTIMEDIA

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "pCI" ComponentFactory a where
    jfieldOf object = object.pCI

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "rAID" ComponentFactory a where
    jfieldOf object = object.rAID

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "sMBUS" ComponentFactory a where
    jfieldOf object = object.sMBUS

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "pIC" ComponentFactory a where
    jfieldOf object = object.pIC

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "class_" ComponentFactory a where
    jfieldOf object = object.class_

instance (a ~ (Component.Component)) => JavaFieldOf.JFieldOf "uNKNOWN" ComponentFactory a where
    jfieldOf object = object.uNKNOWN

instance_ :: ComponentFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ComponentFactory
newRecord_ = do
    header_ <- newJavaHeader
    vGA <- newIORef javaNull
    iDE <- newIORef javaNull
    sCSI <- newIORef javaNull
    bRIDGE <- newIORef javaNull
    eTHERNET <- newIORef javaNull
    uSB <- newIORef javaNull
    mULTIMEDIA <- newIORef javaNull
    pCI <- newIORef javaNull
    rAID <- newIORef javaNull
    sMBUS <- newIORef javaNull
    pIC <- newIORef javaNull
    class_ <- newIORef javaNull
    uNKNOWN <- newIORef javaNull
    let this = ComponentFactory header_ vGA iDE sCSI bRIDGE eTHERNET uSB mULTIMEDIA pCI rAID sMBUS pIC class_ uNKNOWN
    jregisterLevel header_ this
    pure this

initFields_ :: ComponentFactory -> IO ()
initFields_ this = do
    jset this.vGA =<< (Component.new_1 "VGA")
    jset this.iDE =<< (Component.new_1 "IDE")
    jset this.sCSI =<< (Component.new_1 "SCSI")
    jset this.bRIDGE =<< (Component.new_1 "bridge")
    jset this.eTHERNET =<< (Component.new_1 "Ethernet")
    jset this.uSB =<< (Component.new_1 "USB")
    jset this.mULTIMEDIA =<< (Component.new_1 "Multimedia")
    jset this.pCI =<< (Component.new_1 "PCI")
    jset this.rAID =<< (Component.new_1 "RAID")
    jset this.sMBUS =<< (Component.new_1 "SMBus")
    jset this.pIC =<< (Component.new_1 "PIC")
    jset this.class_ =<< (Component.new_1 "Class")
    jset this.uNKNOWN =<< (Component.new_1 (jget ((jio (CommonStrings.getInstance))).uNKNOWN))
    pure ()

new_ :: IO ComponentFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ComponentFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ComponentFactory)
getInstance = do
        jpure (ComponentFactory.instance_)


