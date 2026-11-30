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
-- package org.allbinary.game.ag.ai
module TopUBoundBounceAIFactory where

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
import qualified BoundBounceAI -- same package or java.lang
import qualified ReverseVelocityBoundsVisitor -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified BasicDecimal -- same package or java.lang
import qualified LayerBounds -- same package or java.lang
import qualified ArtificialIntelligenceInterface -- org.allbinary.ai.ArtificialIntelligenceInterface
import qualified TopULayerBounds -- org.allbinary.bounds.TopULayerBounds
import qualified ArtificialIntelligenceInterfaceFactoryInterface -- org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface
import qualified GameInput -- org.allbinary.game.input.GameInput
import qualified VelocityInterface -- org.allbinary.game.physics.velocity.VelocityInterface
import qualified VelocityInterfaceCompositeInterface -- org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
import qualified GPoint -- org.allbinary.graphics.GPoint
import qualified PointFactory -- org.allbinary.graphics.PointFactory
import qualified Rectangle -- org.allbinary.graphics.Rectangle
import qualified DisplayInfoSingleton -- org.allbinary.graphics.displayable.DisplayInfoSingleton
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified ABHashtable -- org.allbinary.util.ABHashtable

default (Int, Int64, Double)

-- implements ArtificialIntelligenceInterfaceFactoryInterface
data TopUBoundBounceAIFactory = TopUBoundBounceAIFactory
    { header_ :: JavaHeader
    }

instance JavaNull TopUBoundBounceAIFactory where
    javaNull = javaNullRecord "TopUBoundBounceAIFactory"

instance JavaEquals TopUBoundBounceAIFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq TopUBoundBounceAIFactory where
    (==) = jrecordEquals

instance JavaObjectClass TopUBoundBounceAIFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.ag.ai.TopUBoundBounceAIFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO TopUBoundBounceAIFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = TopUBoundBounceAIFactory header_
    jregisterLevel header_ this
    ArtificialIntelligenceInterfaceFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_impl this)
    pure this

initFields_ :: TopUBoundBounceAIFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO TopUBoundBounceAIFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: TopUBoundBounceAIFactory -> IO ()
init_ this = do
    initFields_ this


-- throws Exception
getInstance :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)
getInstance object_ a1 a2 a3 = jmethod object_ "getInstance" (\() -> (getInstance_impl (javaCast object_ :: TopUBoundBounceAIFactory))) () a1 a2 a3

getInstance_super :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)
getInstance_super object_ a1 a2 a3 = (getInstance_impl (javaCast object_ :: TopUBoundBounceAIFactory)) a1 a2 a3

getInstance_impl :: TopUBoundBounceAIFactory -> ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)
getInstance_impl this hashtable ownerLayerInterface gameInput = do
        velocityInterfaceCompositeInterface <- jpure ((javaCast ownerLayerInterface :: VelocityInterfaceCompositeInterface.VelocityInterfaceCompositeInterface))
        velocityInterface <- jpure ((javaCast (jio (VelocityInterfaceCompositeInterface.getVelocityProperties velocityInterfaceCompositeInterface)) :: VelocityInterface.VelocityInterface))
        maxDistancePerTick <- jpure ((((jio (VelocityInterface.getMaxForwardVelocity velocityInterface)) `Data.Bits.shiftR` (jio (BasicDecimal.getScaledFactor ((jio (VelocityInterface.getVelocityXBasicDecimalP velocityInterface))))))))
        halfWidth <- jpure (((((jio (AllBinaryLayer.getWidth ownerLayerInterface)) * 2) + maxDistancePerTick) + 1))
        halfHeight <- jpure (((((jio (AllBinaryLayer.getHeight ownerLayerInterface)) * 2) + maxDistancePerTick) + 1))
        point <- (PointFactory.createXY ((jio (PointFactory.getInstance))) halfWidth (halfHeight + 60))
        displayInfo <- (DisplayInfoSingleton.getInstance)
        rectangle <- (Rectangle.new_3 point ((((jio (DisplayInfoSingleton.getLastWidth displayInfo)) - halfWidth) - (jio (GPoint.getX point)))) ((((jio (DisplayInfoSingleton.getLastHeight displayInfo)) - halfHeight) - (jio (GPoint.getY point)))))
        (fmap (\value_ -> javaCast value_ :: ArtificialIntelligenceInterface.ArtificialIntelligenceInterface) (BoundBounceAI.new_4 ownerLayerInterface gameInput (javaCast (jio (TopULayerBounds.new_1 rectangle))) (javaCast (jio (ReverseVelocityBoundsVisitor.new_1 (javaCast ownerLayerInterface))))))


