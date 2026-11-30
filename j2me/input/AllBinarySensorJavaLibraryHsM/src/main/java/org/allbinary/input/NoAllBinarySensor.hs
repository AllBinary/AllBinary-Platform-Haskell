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
-- package org.allbinary.input
module NoAllBinarySensor (module NoAllBinarySensor, module AllBinarySensor) where

import AllBinarySensor hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, instance_)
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
import qualified AllBinarySensor

default (Int, Int64, Double)

data NoAllBinarySensor = NoAllBinarySensor
    { header_ :: JavaHeader
    , base :: AllBinarySensor.AllBinarySensor
    }

instance JavaNull NoAllBinarySensor where
    javaNull = javaNullRecord "NoAllBinarySensor"

instance JavaEquals NoAllBinarySensor where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NoAllBinarySensor where
    (==) = jrecordEquals

instance JavaObjectClass NoAllBinarySensor where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.NoAllBinarySensor"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (AllBinarySensor.AllBinarySensor) a => JavaFieldOf.JFieldOf n NoAllBinarySensor a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: NoAllBinarySensor
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO NoAllBinarySensor
newRecord_ = do
    base <- AllBinarySensor.newRecord_
    let header_ = base.header_
    let this = NoAllBinarySensor header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: NoAllBinarySensor -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (NoAllBinarySensor)
getInstance = do
        jpure (NoAllBinarySensor.instance_)

new_ :: IO NoAllBinarySensor
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NoAllBinarySensor -> IO ()
init_ this = do
        AllBinarySensor.init_ this.base
        initFields_ this
        pure ()
        pure ()


