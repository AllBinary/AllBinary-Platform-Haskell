{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2006 AllBinary 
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
-- package org.allbinary.game.layer.building
module BuildingNumberHud (module BuildingNumberHud, module NumberStringHud) where

import NumberStringHud hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, updateMeasurement, updateMeasurement_super, updateMeasurement_impl, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement)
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
import qualified BasicHud -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified Font -- javax.microedition.lcdui.Font
import qualified Graphics -- javax.microedition.lcdui.Graphics
import qualified NumberStringHud -- org.allbinary.game.ag.layer.hud.basic.NumberStringHud
import qualified NumberStringHudFactory -- org.allbinary.game.ag.layer.hud.basic.NumberStringHudFactory
import qualified SelectionHudPaintable -- org.allbinary.game.layer.SelectionHudPaintable
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified BasicHudFactory -- org.allbinary.game.graphics.hud.BasicHudFactory
import qualified NullPathFindingLayer -- org.allbinary.game.layer.NullPathFindingLayer
import qualified PathFindingLayerInterface -- org.allbinary.game.layer.PathFindingLayerInterface
import qualified BasicColor -- org.allbinary.graphics.color.BasicColor
import qualified MyFontProcessor -- org.allbinary.graphics.font.MyFontProcessor
import qualified MathUtil -- org.allbinary.logic.math.MathUtil

default (Int, Int64, Double)

data BuildingNumberHud = BuildingNumberHud
    { header_ :: JavaHeader
    , base :: NumberStringHud.NumberStringHud
    , baseTextX :: IORef (Int)
    , baseY :: IORef (Int)
    , row :: IORef (Int)
    , prefixLength :: IORef (Int)
    , positionBeforeMeasurement :: IORef (Bool)
    }

instance JavaNull BuildingNumberHud where
    javaNull = javaNullRecord "BuildingNumberHud"

instance JavaEquals BuildingNumberHud where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BuildingNumberHud where
    (==) = jrecordEquals

instance JavaObjectClass BuildingNumberHud where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.building.BuildingNumberHud"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (NumberStringHud.NumberStringHud) a => JavaFieldOf.JFieldOf n BuildingNumberHud a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "baseTextX" BuildingNumberHud a where
    jfieldOf object = object.baseTextX

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "baseY" BuildingNumberHud a where
    jfieldOf object = object.baseY

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "row" BuildingNumberHud a where
    jfieldOf object = object.row

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "prefixLength" BuildingNumberHud a where
    jfieldOf object = object.prefixLength

instance (a ~ (Bool)) => JavaFieldOf.JFieldOf "positionBeforeMeasurement" BuildingNumberHud a where
    jfieldOf object = object.positionBeforeMeasurement

newRecord_ :: IO BuildingNumberHud
newRecord_ = do
    base <- NumberStringHud.newRecord_
    let header_ = base.header_
    baseTextX <- newIORef 0
    baseY <- newIORef 0
    row <- newIORef 0
    prefixLength <- newIORef 0
    positionBeforeMeasurement <- newIORef False
    let this = BuildingNumberHud header_ base baseTextX baseY row prefixLength positionBeforeMeasurement
    jregisterLevel header_ this
    jregisterMethod header_ "updateMeasurement" (\() -> updateMeasurement_impl this)
    pure this

initFields_ :: BuildingNumberHud -> IO ()
initFields_ this = do
    pure ()

new_9 :: String -> Int -> BasicHudFactory.BasicHudFactory -> BasicColor.BasicColor -> Int -> Int -> Int -> Int -> Bool -> IO BuildingNumberHud
new_9 label maximum basicHudFactory basicColor baseTextX baseY row prefixLength positionBeforeMeasurement = do
    this <- newRecord_
    init_9 this label maximum basicHudFactory basicColor baseTextX baseY row prefixLength positionBeforeMeasurement
    pure this

init_9 :: BuildingNumberHud -> String -> Int -> BasicHudFactory.BasicHudFactory -> BasicColor.BasicColor -> Int -> Int -> Int -> Int -> Bool -> IO ()
init_9 this label maximum basicHudFactory basicColor baseTextX baseY row prefixLength positionBeforeMeasurement = do
        NumberStringHud.init_6 this.base (label) (maximum) (jget (basicHudFactory).aBSOLUTE) (jget (basicHudFactory).hORIZONTAL) (0) (basicColor)
        initFields_ this
        pure () -- super(...) is in the record above
        jset (this).baseTextX (baseTextX)
        jset (this).baseY (baseY)
        jset (this).row (row)
        jset (this).prefixLength (prefixLength)
        jset (this).positionBeforeMeasurement (positionBeforeMeasurement)
        pure ()


updateMeasurement :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
updateMeasurement object_ a1 = jmethod object_ "updateMeasurement" (\() -> (updateMeasurement_impl (javaCast object_ :: BuildingNumberHud))) () a1

updateMeasurement_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
updateMeasurement_super object_ a1 = (updateMeasurement_impl (javaCast object_ :: BuildingNumberHud)) a1

updateMeasurement_impl :: BuildingNumberHud -> Graphics.Graphics -> IO (())
updateMeasurement_impl this graphics = do
        when (Prelude.not (jget (this).positionBeforeMeasurement)) $ do
            Control.Monad.void (NumberStringHud.updateMeasurement_super this.base graphics)
        font <- (Graphics.getFont graphics)
        jset (JavaFieldOf.jfieldOf @"updateMaxWidth" (this)) (((jget (this).baseTextX) + ((jget (this).prefixLength) * (jio (Font.getHeight font)))))
        jset (JavaFieldOf.jfieldOf @"updateMaxHeight" (this)) (((jget (this).baseY) + ((jget (this).row) * (jio (Font.getHeight font)))))
        when (jget (this).positionBeforeMeasurement) $ do
            Control.Monad.void (NumberStringHud.updateMeasurement_super this.base graphics)
        pure ()


