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
-- package org.allbinary.input.automation.module.game
module HitPointGameObjectInterface (module HitPointGameObjectInterface, module MeteredGameObjectInterface) where

import MeteredGameObjectInterface hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, isMoreThan, isMoreThan_super, isMoreThan_impl, isCloseDeath, isCloseDeath_super, isCloseDeath_impl, isDamaged, isDamaged_super, isDamaged_impl, toString)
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
import qualified MeteredGameObjectInterface

default (Int, Int64, Double)

-- Java interface: the classes that implement it have these functions
data HitPointGameObjectInterface = HitPointGameObjectInterface
    { header_ :: JavaHeader
    }

instance JavaNull HitPointGameObjectInterface where
    javaNull = javaNullRecord "HitPointGameObjectInterface"

instance JavaEquals HitPointGameObjectInterface where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq HitPointGameObjectInterface where
    (==) = jrecordEquals

instance JavaObjectClass HitPointGameObjectInterface where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.automation.module.game.HitPointGameObjectInterface"

fromHeader_ :: JavaHeader -> HitPointGameObjectInterface
fromHeader_ header = HitPointGameObjectInterface header

registerInterface_ :: JavaHeader -> IO ()
registerInterface_ header = do
    jregisterLevel header (HitPointGameObjectInterface header)
    MeteredGameObjectInterface.registerInterface_ header

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()


isMoreThan :: (JavaObjectClass this_) => this_ -> Float -> IO (Bool)
isMoreThan object_ a1 = jmethod object_ "isMoreThan" (\() -> (isMoreThan_impl (javaCast object_ :: HitPointGameObjectInterface))) () a1

isMoreThan_super :: (JavaObjectClass this_) => this_ -> Float -> IO (Bool)
isMoreThan_super object_ a1 = (isMoreThan_impl (javaCast object_ :: HitPointGameObjectInterface)) a1

isMoreThan_impl :: HitPointGameObjectInterface -> Float -> IO (Bool)
isMoreThan_impl this aFloat = javaAbstractMethod "isMoreThan"


isCloseDeath :: (JavaObjectClass this_) => this_ -> IO (Bool)
isCloseDeath object_ = jmethod object_ "isCloseDeath" (\() -> (isCloseDeath_impl (javaCast object_ :: HitPointGameObjectInterface))) ()

isCloseDeath_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isCloseDeath_super object_ = (isCloseDeath_impl (javaCast object_ :: HitPointGameObjectInterface))

isCloseDeath_impl :: HitPointGameObjectInterface -> IO (Bool)
isCloseDeath_impl this = javaAbstractMethod "isCloseDeath"


isDamaged :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDamaged object_ = jmethod object_ "isDamaged" (\() -> (isDamaged_impl (javaCast object_ :: HitPointGameObjectInterface))) ()

isDamaged_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isDamaged_super object_ = (isDamaged_impl (javaCast object_ :: HitPointGameObjectInterface))

isDamaged_impl :: HitPointGameObjectInterface -> IO (Bool)
isDamaged_impl this = javaAbstractMethod "isDamaged"


