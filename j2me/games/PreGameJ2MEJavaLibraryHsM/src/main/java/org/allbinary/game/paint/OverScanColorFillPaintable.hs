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
-- package org.allbinary.game.paint
module OverScanColorFillPaintable (module OverScanColorFillPaintable, module ColorFillPaintable) where

import ColorFillPaintable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, paint, paint_super, paint_impl)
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
import qualified DisplayInfoSingleton -- same package or java.lang
import qualified ColorFillBasePaintable -- same package or java.lang
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified ColorFillPaintable

default (Int, Int64, Double)

data OverScanColorFillPaintable = OverScanColorFillPaintable
    { header_ :: JavaHeader
    , base :: ColorFillPaintable.ColorFillPaintable
    }

instance JavaNull OverScanColorFillPaintable where
    javaNull = javaNullRecord "OverScanColorFillPaintable"

instance JavaEquals OverScanColorFillPaintable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OverScanColorFillPaintable where
    (==) = jrecordEquals

instance JavaObjectClass OverScanColorFillPaintable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.paint.OverScanColorFillPaintable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ColorFillPaintable.ColorFillPaintable) a => JavaFieldOf.JFieldOf n OverScanColorFillPaintable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO OverScanColorFillPaintable
newRecord_ = do
    base <- ColorFillPaintable.newRecord_
    let header_ = base.header_
    let this = OverScanColorFillPaintable header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    pure this

initFields_ :: OverScanColorFillPaintable -> IO ()
initFields_ this = do
    pure ()

new_1 :: BasicColor.BasicColor -> IO OverScanColorFillPaintable
new_1 basicColor = do
    this <- newRecord_
    init_1 this basicColor
    pure this

init_1 :: OverScanColorFillPaintable -> BasicColor.BasicColor -> IO ()
init_1 this basicColor = do
        ColorFillPaintable.init_1 this.base (basicColor)
        initFields_ this
        pure () -- super(...) is in the record above
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: OverScanColorFillPaintable))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: OverScanColorFillPaintable)) a1

paint_impl :: OverScanColorFillPaintable -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
        Control.Monad.void (Graphics.setColor graphics (jget (this).base.base.colorP))
        Control.Monad.void (Graphics.fillRect graphics (Prelude.negate (jio (Graphics.getClipX graphics))) (Prelude.negate (jio (Graphics.getClipY graphics))) ((jio (DisplayInfoSingleton.getLastWidth ((jget (this).base.displayInfoSingleton)))) + (((jio (Graphics.getClipX graphics)) * 2))) ((jio (DisplayInfoSingleton.getLastHeight ((jget (this).base.displayInfoSingleton)))) + (((jio (Graphics.getClipY graphics)) * 2))))
        pure ()


