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
-- package org.allbinary.game.tick
module TickableLayerManager (module TickableLayerManager, module LayerManager) where

import LayerManager hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15)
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
import qualified LayerManager -- org.allbinary.layer.LayerManager
import qualified LayerManagerNoDebug -- org.allbinary.layer.LayerManagerNoDebug

default (Int, Int64, Double)

data TickableLayerManager = TickableLayerManager
    { header_ :: JavaHeader
    , base :: LayerManager.LayerManager
    }

instance JavaNull TickableLayerManager where
    javaNull = javaNullRecord "TickableLayerManager"

instance JavaEquals TickableLayerManager where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TickableLayerManager where
    (==) = jrecordEquals

instance JavaObjectClass TickableLayerManager where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.tick.TickableLayerManager"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (LayerManager.LayerManager) a => JavaFieldOf.JFieldOf n TickableLayerManager a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO TickableLayerManager
newRecord_ = do
    base <- LayerManager.newRecord_
    let header_ = base.header_
    let this = TickableLayerManager header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: TickableLayerManager -> IO ()
initFields_ this = do
    pure ()

new_ :: IO TickableLayerManager
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TickableLayerManager -> IO ()
init_ this = do
        LayerManager.init_1 this.base (javaCast (jio (LayerManagerNoDebug.getInstance)))
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


