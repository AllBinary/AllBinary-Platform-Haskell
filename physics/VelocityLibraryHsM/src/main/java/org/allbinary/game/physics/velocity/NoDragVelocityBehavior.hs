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
-- package org.allbinary.game.physics.velocity
module NoDragVelocityBehavior (module NoDragVelocityBehavior, module VelocityBehaviorBase) where

import VelocityBehaviorBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, instance_)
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
import qualified VelocityBehaviorBase

default (Int, Int64, Double)

data NoDragVelocityBehavior = NoDragVelocityBehavior
    { header_ :: JavaHeader
    , base :: VelocityBehaviorBase.VelocityBehaviorBase
    }

instance JavaNull NoDragVelocityBehavior where
    javaNull = javaNullRecord "NoDragVelocityBehavior"

instance JavaEquals NoDragVelocityBehavior where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NoDragVelocityBehavior where
    (==) = jrecordEquals

instance JavaObjectClass NoDragVelocityBehavior where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.physics.velocity.NoDragVelocityBehavior"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (VelocityBehaviorBase.VelocityBehaviorBase) a => JavaFieldOf.JFieldOf n NoDragVelocityBehavior a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: NoDragVelocityBehavior
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO NoDragVelocityBehavior
newRecord_ = do
    base <- VelocityBehaviorBase.newRecord_
    let header_ = base.header_
    let this = NoDragVelocityBehavior header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: NoDragVelocityBehavior -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NoDragVelocityBehavior
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NoDragVelocityBehavior -> IO ()
init_ this = do
    VelocityBehaviorBase.init_ this.base
    initFields_ this


