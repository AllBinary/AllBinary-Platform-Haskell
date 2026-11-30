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
module BuildingInfoHudPaintable (module BuildingInfoHudPaintable, module SelectionHudPaintable) where

import SelectionHudPaintable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, updateMeasurement, updateMeasurement_super, updateMeasurement_impl, setBasicColorP, setBasicColorP_super, setBasicColorP_impl, paint, paint_super, paint_impl, updateSelectionInfo, updateSelectionInfo_super, updateSelectionInfo_impl, setRtsLayer, setRtsLayer_super, setRtsLayer_impl, logUtil, instance_, hEALTH, productivityHud, efficiencyHud, healthHud, maxHealthHud, rtsLayer, currentHealth)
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
import qualified BuildingNumberHud -- same package or java.lang
import qualified BuildingLayer -- same package or java.lang
import qualified Animation -- same package or java.lang
import qualified Health -- same package or java.lang
import qualified AllBinaryGameLayer -- same package or java.lang
import qualified Layer -- same package or java.lang
import qualified BasicHud -- same package or java.lang
import qualified LayerManager -- same package or java.lang
import qualified IndexedAnimation -- same package or java.lang
import qualified PaintableForm -- same package or java.lang
import qualified ABCustomForm -- same package or java.lang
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

data BuildingInfoHudPaintable = BuildingInfoHudPaintable
    { header_ :: JavaHeader
    , base :: SelectionHudPaintable.SelectionHudPaintable
    , logUtil :: IORef (LogUtil.LogUtil)
    , hEALTH :: IORef (String)
    , productivityHud :: IORef (NumberStringHud.NumberStringHud)
    , efficiencyHud :: IORef (NumberStringHud.NumberStringHud)
    , healthHud :: IORef (NumberStringHud.NumberStringHud)
    , maxHealthHud :: IORef (NumberStringHud.NumberStringHud)
    , rtsLayer :: IORef (PathFindingLayerInterface.PathFindingLayerInterface)
    , currentHealth :: IORef (Int)
    }

instance JavaNull BuildingInfoHudPaintable where
    javaNull = javaNullRecord "BuildingInfoHudPaintable"

instance JavaEquals BuildingInfoHudPaintable where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BuildingInfoHudPaintable where
    (==) = jrecordEquals

instance JavaObjectClass BuildingInfoHudPaintable where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.layer.building.BuildingInfoHudPaintable"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (SelectionHudPaintable.SelectionHudPaintable) a => JavaFieldOf.JFieldOf n BuildingInfoHudPaintable a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BuildingInfoHudPaintable a where
    jfieldOf object = object.logUtil

instance (a ~ (String)) => JavaFieldOf.JFieldOf "hEALTH" BuildingInfoHudPaintable a where
    jfieldOf object = object.hEALTH

instance (a ~ (NumberStringHud.NumberStringHud)) => JavaFieldOf.JFieldOf "productivityHud" BuildingInfoHudPaintable a where
    jfieldOf object = object.productivityHud

instance (a ~ (NumberStringHud.NumberStringHud)) => JavaFieldOf.JFieldOf "efficiencyHud" BuildingInfoHudPaintable a where
    jfieldOf object = object.efficiencyHud

instance (a ~ (NumberStringHud.NumberStringHud)) => JavaFieldOf.JFieldOf "healthHud" BuildingInfoHudPaintable a where
    jfieldOf object = object.healthHud

instance (a ~ (NumberStringHud.NumberStringHud)) => JavaFieldOf.JFieldOf "maxHealthHud" BuildingInfoHudPaintable a where
    jfieldOf object = object.maxHealthHud

instance (a ~ (PathFindingLayerInterface.PathFindingLayerInterface)) => JavaFieldOf.JFieldOf "rtsLayer" BuildingInfoHudPaintable a where
    jfieldOf object = object.rtsLayer

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "currentHealth" BuildingInfoHudPaintable a where
    jfieldOf object = object.currentHealth

instance_ :: BuildingInfoHudPaintable
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO BuildingInfoHudPaintable
newRecord_ = do
    base <- SelectionHudPaintable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    hEALTH <- newIORef ""
    productivityHud <- newIORef javaNull
    efficiencyHud <- newIORef javaNull
    healthHud <- newIORef javaNull
    maxHealthHud <- newIORef javaNull
    rtsLayer <- newIORef javaNull
    currentHealth <- newIORef 0
    let this = BuildingInfoHudPaintable header_ base logUtil hEALTH productivityHud efficiencyHud healthHud maxHealthHud rtsLayer currentHealth
    jregisterLevel header_ this
    jregisterMethod header_ "updateMeasurement" (\() -> updateMeasurement_impl this)
    jregisterMethod header_ "setBasicColorP" (\() -> setBasicColorP_impl this)
    jregisterMethod header_ "paint" (\() -> paint_impl this)
    jregisterMethod header_ "updateSelectionInfo" (\() -> updateSelectionInfo_impl this)
    jregisterMethod header_ "setRtsLayer" (\() -> setRtsLayer_impl this)
    pure this

initFields_ :: BuildingInfoHudPaintable -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.hEALTH ("Health:")
    jset this.rtsLayer ((javaCast NullPathFindingLayer.nULL_PATH_FINDING_LAYER :: PathFindingLayerInterface.PathFindingLayerInterface))
    jset this.currentHealth (0)
    pure ()


getInstance :: IO (BuildingInfoHudPaintable)
getInstance = do
        jpure (BuildingInfoHudPaintable.instance_)

new_ :: IO BuildingInfoHudPaintable
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BuildingInfoHudPaintable -> IO ()
init_ this = do
        SelectionHudPaintable.init_ this.base
        initFields_ this
        numberStringHudFactory <- (NumberStringHudFactory.getInstance)
        productivityHud <- newIORef =<< jpure ((jget (numberStringHudFactory).nULL_NUMBER_STRING_HUD))
        efficiencyHud <- newIORef =<< jpure ((jget (numberStringHudFactory).nULL_NUMBER_STRING_HUD))
        healthHud <- newIORef =<< jpure ((jget (numberStringHudFactory).nULL_NUMBER_STRING_HUD))
        maxHealthHud <- newIORef =<< jpure ((jget (numberStringHudFactory).nULL_NUMBER_STRING_HUD))
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget (commonStrings).eXCEPTION) this (jget (commonStrings).cONSTRUCTOR) e)
            ) $ do
            basicHudFactory <- (BasicHudFactory.getInstance)
            basicColor <- (SelectionHudPaintable.getBasicColorP this)
            textX <- jpure ((jget (JavaFieldOf.jfieldOf @"textX" (this))))
            y <- jpure ((jget (JavaFieldOf.jfieldOf @"y" (this))))
            assignedValue <- (fmap (\value_ -> javaCast value_ :: NumberStringHud.NumberStringHud) (BuildingNumberHud.new_9 "Productivity:" 999 basicHudFactory basicColor textX y 1 0 True))
            jset productivityHud (assignedValue)
            assignedValue <- (fmap (\value_ -> javaCast value_ :: NumberStringHud.NumberStringHud) (BuildingNumberHud.new_9 "Efficiency:" 999 basicHudFactory basicColor textX y 2 0 False))
            jset efficiencyHud (assignedValue)
            assignedValue <- (fmap (\value_ -> javaCast value_ :: NumberStringHud.NumberStringHud) (BuildingNumberHud.new_9 (jget (this).hEALTH) 99999 basicHudFactory basicColor textX y 3 0 True))
            jset healthHud (assignedValue)
            assignedValue <- (fmap (\value_ -> javaCast value_ :: NumberStringHud.NumberStringHud) (BuildingNumberHud.new_9 "/ " 99999 basicHudFactory basicColor textX y 3 ((Prelude.length (jget (this).hEALTH)) + 1) False))
            jset maxHealthHud (assignedValue)
        jset (this).productivityHud ((jget productivityHud))
        jset (this).efficiencyHud ((jget efficiencyHud))
        jset (this).healthHud ((jget healthHud))
        jset (this).maxHealthHud ((jget maxHealthHud))
        pure ()


updateMeasurement :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
updateMeasurement object_ a1 = jmethod object_ "updateMeasurement" (\() -> (updateMeasurement_impl (javaCast object_ :: BuildingInfoHudPaintable))) () a1

updateMeasurement_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
updateMeasurement_super object_ a1 = (updateMeasurement_impl (javaCast object_ :: BuildingInfoHudPaintable)) a1

updateMeasurement_impl :: BuildingInfoHudPaintable -> Graphics.Graphics -> IO (())
updateMeasurement_impl this graphics = do
        font <- (Graphics.getFont graphics)
        totalLength <- jpure (((Prelude.length (jget (this).hEALTH)) + (jio (MathUtil.getTotalDigits ((jio (MathUtil.getInstance))) (jget (this).currentHealth)))))
        Control.Monad.void (NumberStringHud.setX ((jget (this).maxHealthHud)) ((jget (JavaFieldOf.jfieldOf @"textX" (this))) + (jio (MyFontProcessor.defaultStringWidth font totalLength))))
        assignedValue <- (MyFontProcessor.getInstance)
        jset (JavaFieldOf.jfieldOf @"myFontProcessor" (this)) (assignedValue)
        pure ()


setBasicColorP :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP object_ a1 = jmethod object_ "setBasicColorP" (\() -> (setBasicColorP_impl (javaCast object_ :: BuildingInfoHudPaintable))) () a1

setBasicColorP_super :: (JavaObjectClass this_) => this_ -> BasicColor.BasicColor -> IO (())
setBasicColorP_super object_ a1 = (setBasicColorP_impl (javaCast object_ :: BuildingInfoHudPaintable)) a1

setBasicColorP_impl :: BuildingInfoHudPaintable -> BasicColor.BasicColor -> IO (())
setBasicColorP_impl this basicColor = do
        Control.Monad.void (SelectionHudPaintable.setBasicColorP_super this.base basicColor)
        Control.Monad.void (NumberStringHud.setBasicColorP ((jget (this).productivityHud)) basicColor)
        Control.Monad.void (NumberStringHud.setBasicColorP ((jget (this).efficiencyHud)) basicColor)
        Control.Monad.void (NumberStringHud.setBasicColorP ((jget (this).healthHud)) basicColor)
        Control.Monad.void (NumberStringHud.setBasicColorP ((jget (this).maxHealthHud)) basicColor)
        pure ()


paint :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint object_ a1 = jmethod object_ "paint" (\() -> (paint_impl (javaCast object_ :: BuildingInfoHudPaintable))) () a1

paint_super :: (JavaObjectClass this_) => this_ -> Graphics.Graphics -> IO (())
paint_super object_ a1 = (paint_impl (javaCast object_ :: BuildingInfoHudPaintable)) a1

paint_impl :: BuildingInfoHudPaintable -> Graphics.Graphics -> IO (())
paint_impl this graphics = do
        Control.Monad.void (SelectionHudPaintable.paint_super this.base graphics)
        Control.Monad.void (MyFontProcessor.process ((jget (JavaFieldOf.jfieldOf @"myFontProcessor" (this)))) graphics)
        Control.Monad.void (NumberStringHud.paint ((jget (this).productivityHud)) graphics)
        Control.Monad.void (NumberStringHud.paint ((jget (this).efficiencyHud)) graphics)
        Control.Monad.void (NumberStringHud.paint ((jget (this).healthHud)) graphics)
        Control.Monad.void (NumberStringHud.paint ((jget (this).maxHealthHud)) graphics)
        Control.Monad.void (Animation.paintXY ((jio (SelectionHudPaintable.getAnimationInterface this))) graphics (jget (JavaFieldOf.jfieldOf @"imageX" (this))) (jget (JavaFieldOf.jfieldOf @"y" (this))))
        pure ()


updateSelectionInfo :: (JavaObjectClass this_) => this_ -> IO (())
updateSelectionInfo object_ = jmethod object_ "updateSelectionInfo" (\() -> (updateSelectionInfo_impl (javaCast object_ :: BuildingInfoHudPaintable))) ()

updateSelectionInfo_super :: (JavaObjectClass this_) => this_ -> IO (())
updateSelectionInfo_super object_ = (updateSelectionInfo_impl (javaCast object_ :: BuildingInfoHudPaintable))

updateSelectionInfo_impl :: BuildingInfoHudPaintable -> IO (())
updateSelectionInfo_impl this = do
        buildingLayer <- jpure ((javaCast (jget (this).rtsLayer) :: BuildingLayer.BuildingLayer))
        Control.Monad.void (SelectionHudPaintable.setName this (jio (BuildingLayer.getName buildingLayer)))
        Control.Monad.void (SelectionHudPaintable.setAnimationInterface this (jio (BuildingLayer.getVerticleBuildAnimationInterface buildingLayer)))
        Control.Monad.void (NumberStringHud.set ((jget (this).productivityHud)) (jio (BuildingLayer.getProductivity buildingLayer)))
        Control.Monad.void (NumberStringHud.set ((jget (this).efficiencyHud)) ((jio (BuildingLayer.getEfficiency buildingLayer)) `quot` 100))
        assignedValue <- (Health.getHealth ((jio (BuildingLayer.getHealthInterface buildingLayer))))
        jset (this).currentHealth (assignedValue)
        Control.Monad.void (NumberStringHud.set ((jget (this).healthHud)) (jget (this).currentHealth))
        jset (JavaFieldOf.jfieldOf @"myFontProcessor" (this)) ((jget (JavaFieldOf.jfieldOf @"updateMyFontProcessor" (this))))
        Control.Monad.void (NumberStringHud.set ((jget (this).maxHealthHud)) (jio (Health.getMaxHealth ((jio (BuildingLayer.getHealthInterface buildingLayer))))))
        pure ()


setRtsLayer :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setRtsLayer object_ a1 = jmethod object_ "setRtsLayer" (\() -> (setRtsLayer_impl (javaCast object_ :: BuildingInfoHudPaintable))) () a1

setRtsLayer_super :: (JavaObjectClass this_) => this_ -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setRtsLayer_super object_ a1 = (setRtsLayer_impl (javaCast object_ :: BuildingInfoHudPaintable)) a1

setRtsLayer_impl :: BuildingInfoHudPaintable -> PathFindingLayerInterface.PathFindingLayerInterface -> IO (())
setRtsLayer_impl this rtsLayer = do
        jset (this).rtsLayer (rtsLayer)
        pure ()

-- Java nested class BuildingNumberHud: move it to its own module BuildingNumberHud

