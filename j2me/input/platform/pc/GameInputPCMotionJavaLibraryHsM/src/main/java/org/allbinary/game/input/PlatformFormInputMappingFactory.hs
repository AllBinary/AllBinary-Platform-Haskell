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
-- package org.allbinary.game.input
module PlatformFormInputMappingFactory where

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
import qualified Any -- same package or java.lang
import qualified PCKeyFactory -- same package or java.lang
import qualified GameKeyFactory -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified InputToGameKeyMapping -- org.allbinary.game.input.mapping.InputToGameKeyMapping
import qualified BasicTouchInputFactory -- org.allbinary.input.motion.button.BasicTouchInputFactory
import qualified NullUtil -- org.allbinary.logic.NullUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data PlatformFormInputMappingFactory = PlatformFormInputMappingFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , inputToGameKeyMapping :: IORef (InputToGameKeyMapping.InputToGameKeyMapping)
    }

instance JavaNull PlatformFormInputMappingFactory where
    javaNull = javaNullRecord "PlatformFormInputMappingFactory"

instance JavaEquals PlatformFormInputMappingFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PlatformFormInputMappingFactory where
    (==) = jrecordEquals

instance JavaObjectClass PlatformFormInputMappingFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.PlatformFormInputMappingFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" PlatformFormInputMappingFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (InputToGameKeyMapping.InputToGameKeyMapping)) => JavaFieldOf.JFieldOf "inputToGameKeyMapping" PlatformFormInputMappingFactory a where
    jfieldOf object = object.inputToGameKeyMapping

{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO (newIORef ((jget ((jio (NullUtil.getInstance))).nULL_OBJECT)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO PlatformFormInputMappingFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    inputToGameKeyMapping <- newIORef javaNull
    let this = PlatformFormInputMappingFactory header_ logUtil inputToGameKeyMapping
    jregisterLevel header_ this
    jregisterMethod header_ "getOrCreate" (\() -> getOrCreate_impl this)
    pure this

initFields_ :: PlatformFormInputMappingFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.inputToGameKeyMapping =<< (InputToGameKeyMapping.getNullInstance)
    pure ()

new_ :: IO PlatformFormInputMappingFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PlatformFormInputMappingFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (PlatformFormInputMappingFactory)
getInstance = do
        readIORef PlatformFormInputMappingFactory.instance_ >>= \javaGuardValue_ -> when (javaGuardValue_ == (jget ((jio (NullUtil.getInstance))).nULL_OBJECT)) $ do
            assignedValue <- (fmap jtoObject (new_))
            jset PlatformFormInputMappingFactory.instance_ (assignedValue)
        jpure ((javaCast (jget PlatformFormInputMappingFactory.instance_) :: PlatformFormInputMappingFactory))


getOrCreate :: (JavaObjectClass this_) => this_ -> IO (InputToGameKeyMapping.InputToGameKeyMapping)
getOrCreate object_ = jmethod object_ "getOrCreate" (\() -> (getOrCreate_impl (javaCast object_ :: PlatformFormInputMappingFactory))) ()

getOrCreate_super :: (JavaObjectClass this_) => this_ -> IO (InputToGameKeyMapping.InputToGameKeyMapping)
getOrCreate_super object_ = (getOrCreate_impl (javaCast object_ :: PlatformFormInputMappingFactory))

getOrCreate_impl :: PlatformFormInputMappingFactory -> IO (InputToGameKeyMapping.InputToGameKeyMapping)
getOrCreate_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).gET_INSTANCE) e)
            ) $ do
            readIORef (this).inputToGameKeyMapping >>= \javaGuardValue_ -> when (javaGuardValue_ == (jio (InputToGameKeyMapping.getNullInstance))) $ do
                pcKeyFactory <- (PCKeyFactory.getInstance)
                inputToGameKeyMapping <- (InputToGameKeyMapping.new_)
                gameKeyFactory <- (GameKeyFactory.getInstance)
                basicTouchInputFactory <- (BasicTouchInputFactory.getInstance)
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (pcKeyFactory).dPAD_UP)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (pcKeyFactory).dPAD_DOWN)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (pcKeyFactory).dPAD_LEFT)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (pcKeyFactory).dPAD_RIGHT)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).kEY_NUM1)) (javaCast (jget (pcKeyFactory).eNTER)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).uP)) (javaCast (jget (basicTouchInputFactory).uP)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).lEFT)) (javaCast (jget (basicTouchInputFactory).lEFT)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).rIGHT)) (javaCast (jget (basicTouchInputFactory).rIGHT)))
                Control.Monad.void (InputToGameKeyMapping.add inputToGameKeyMapping (javaCast (jget (gameKeyFactory).dOWN)) (javaCast (jget (basicTouchInputFactory).dOWN)))
                jset (this).inputToGameKeyMapping (inputToGameKeyMapping)
        jpure ((jget (this).inputToGameKeyMapping))


