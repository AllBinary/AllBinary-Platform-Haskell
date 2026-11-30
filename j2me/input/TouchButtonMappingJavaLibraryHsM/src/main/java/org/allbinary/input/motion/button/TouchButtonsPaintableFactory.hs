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
-- package org.allbinary.input.motion.button
module TouchButtonsPaintableFactory where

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
import qualified TouchButtonsPaintable -- same package or java.lang
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified Paintable -- org.allbinary.graphics.paint.Paintable

default (Int, Int64, Double)

data TouchButtonsPaintableFactory = TouchButtonsPaintableFactory
    { header_ :: JavaHeader
    }

instance JavaNull TouchButtonsPaintableFactory where
    javaNull = javaNullRecord "TouchButtonsPaintableFactory"

instance JavaEquals TouchButtonsPaintableFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TouchButtonsPaintableFactory where
    (==) = jrecordEquals

instance JavaObjectClass TouchButtonsPaintableFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.input.motion.button.TouchButtonsPaintableFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TouchButtonsPaintableFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = TouchButtonsPaintableFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: TouchButtonsPaintableFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO TouchButtonsPaintableFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TouchButtonsPaintableFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: BasicColor.BasicColor -> IO (Paintable.Paintable)
getInstance basicColor = do
        (fmap (\value_ -> javaCast value_ :: Paintable.Paintable) (TouchButtonsPaintable.new_1 basicColor))


