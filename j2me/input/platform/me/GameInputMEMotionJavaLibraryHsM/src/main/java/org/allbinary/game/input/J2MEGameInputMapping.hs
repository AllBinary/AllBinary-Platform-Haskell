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
module J2MEGameInputMapping (module J2MEGameInputMapping, module PersistentInputMapping) where

import PersistentInputMapping hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, init, init_super, init_impl, isDelete, isDelete_super, isDelete_impl, isSystemInput, isSystemInput_super, isSystemInput_impl)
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
import qualified J2MEKeyFactory -- same package or java.lang
import qualified GameKeyFactory -- same package or java.lang
import qualified Input -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified InputToGameKeyMapping -- same package or java.lang
import qualified InputMapping -- same package or java.lang
import qualified GamePersistanceStrings -- org.allbinary.game.configuration.persistance.GamePersistanceStrings
import qualified PersistentInputMapping -- org.allbinary.game.input.mapping.PersistentInputMapping
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface

default (Int, Int64, Double)

data J2MEGameInputMapping = J2MEGameInputMapping
    { header_ :: JavaHeader
    , base :: PersistentInputMapping.PersistentInputMapping
    }

instance JavaNull J2MEGameInputMapping where
    javaNull = javaNullRecord "J2MEGameInputMapping"

instance JavaEquals J2MEGameInputMapping where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq J2MEGameInputMapping where
    (==) = jrecordEquals

instance JavaObjectClass J2MEGameInputMapping where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.input.J2MEGameInputMapping"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PersistentInputMapping.PersistentInputMapping) a => JavaFieldOf.JFieldOf n J2MEGameInputMapping a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO J2MEGameInputMapping
newRecord_ = do
    base <- PersistentInputMapping.newRecord_
    let header_ = base.header_
    let this = J2MEGameInputMapping header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "isDelete" (\() -> isDelete_impl this)
    jregisterMethod header_ "isSystemInput" (\() -> isSystemInput_impl this)
    pure this

initFields_ :: J2MEGameInputMapping -> IO ()
initFields_ this = do
    pure ()

new_ :: IO J2MEGameInputMapping
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: J2MEGameInputMapping -> IO ()
init_ this = do
        PersistentInputMapping.init_1 this.base (jget ((jio (GamePersistanceStrings.getInstance))).sAVED_INPUT_CONFIGURATION_RECORD_ID)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


-- throws Exception
init :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
init object_ a1 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: J2MEGameInputMapping))) () a1

init_super :: (JavaObjectClass this_) => this_ -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
init_super object_ a1 = (init_impl (javaCast object_ :: J2MEGameInputMapping)) a1

init_impl :: J2MEGameInputMapping -> AbeClientInformationInterface.AbeClientInformationInterface -> IO (())
init_impl this abeClientInformation = do
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).sTART) this (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNIT))
        Control.Monad.void (J2MEKeyFactory.init ((jio (J2MEKeyFactory.getInstance))))
        Control.Monad.void (PersistentInputMapping.init_super this.base abeClientInformation)
        when (((jio (PersistentInputMapping.getTotalMapped this)) == 0) || (jio (PersistentInputMapping.isDefaultNew this))) $ do
            Control.Monad.void (InputToGameKeyMapping.addMapping ((jio (PersistentInputMapping.getInputMapping this))) (jio (PersistentInputMapping.getDefault this)))
            Control.Monad.void (PersistentInputMapping.save this abeClientInformation)
        pure ()


isDelete :: (JavaObjectClass this_) => this_ -> Input.Input -> IO (Bool)
isDelete object_ a1 = jmethod object_ "isDelete" (\() -> (isDelete_impl (javaCast object_ :: J2MEGameInputMapping))) () a1

isDelete_super :: (JavaObjectClass this_) => this_ -> Input.Input -> IO (Bool)
isDelete_super object_ a1 = (isDelete_impl (javaCast object_ :: J2MEGameInputMapping)) a1

isDelete_impl :: J2MEGameInputMapping -> Input.Input -> IO (Bool)
isDelete_impl this input = do
    javaCatchReturn $ do
        if ((jtoObject input) == (jtoObject (jget ((jio (GameKeyFactory.getInstance))).gAME_D))) then do
            javaReturn (True :: Bool)
        else do
            javaReturn (False :: Bool)


isSystemInput :: (JavaObjectClass this_) => this_ -> Input.Input -> IO (Bool)
isSystemInput object_ a1 = jmethod object_ "isSystemInput" (\() -> (isSystemInput_impl (javaCast object_ :: J2MEGameInputMapping))) () a1

isSystemInput_super :: (JavaObjectClass this_) => this_ -> Input.Input -> IO (Bool)
isSystemInput_super object_ a1 = (isSystemInput_impl (javaCast object_ :: J2MEGameInputMapping)) a1

isSystemInput_impl :: J2MEGameInputMapping -> Input.Input -> IO (Bool)
isSystemInput_impl this input = do
        jpure (False)


