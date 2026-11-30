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
module NullAIFactory where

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
import qualified NullAI -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified ArtificialIntelligenceInterface -- org.allbinary.ai.ArtificialIntelligenceInterface
import qualified ArtificialIntelligenceInterfaceFactoryInterface -- org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface
import qualified GameInput -- org.allbinary.game.input.GameInput
import qualified AllBinaryLayer -- org.allbinary.layer.AllBinaryLayer
import qualified ABHashtable -- org.allbinary.util.ABHashtable

default (Int, Int64, Double)

-- implements ArtificialIntelligenceInterfaceFactoryInterface
data NullAIFactory = NullAIFactory
    { header_ :: JavaHeader
    }

instance JavaNull NullAIFactory where
    javaNull = javaNullRecord "NullAIFactory"

instance JavaEquals NullAIFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq NullAIFactory where
    (==) = jrecordEquals

instance JavaObjectClass NullAIFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.game.ag.ai.NullAIFactory"

nULL_AI :: IORef (NullAI.NullAI)
{-# NOINLINE nULL_AI #-}
nULL_AI = unsafePerformIO ((NullAI.new_) >>= newIORef)

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO NullAIFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = NullAIFactory header_
    jregisterLevel header_ this
    ArtificialIntelligenceInterfaceFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getInstance" (\() -> getInstance_j3_impl this)
    pure this

initFields_ :: NullAIFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO NullAIFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: NullAIFactory -> IO ()
init_ this = do
    initFields_ this


getInstance_j3 :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)
getInstance_j3 object_ a1 a2 a3 = jmethod object_ "getInstance" (\() -> (getInstance_j3_impl (javaCast object_ :: NullAIFactory))) () a1 a2 a3

getInstance_j3_super :: (JavaObjectClass this_) => this_ -> ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)
getInstance_j3_super object_ a1 a2 a3 = (getInstance_j3_impl (javaCast object_ :: NullAIFactory)) a1 a2 a3

getInstance_j3_impl :: NullAIFactory -> ABHashtable.ABHashtable -> AllBinaryLayer.AllBinaryLayer -> GameInput.GameInput -> IO (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)
getInstance_j3_impl this hashtable ownerLayerInterface gameInput = do
        jpure ((javaCast (jget NullAIFactory.nULL_AI) :: ArtificialIntelligenceInterface.ArtificialIntelligenceInterface))


getInstance_j0 :: IO (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)
getInstance_j0 = do
        jpure ((javaCast (jget NullAIFactory.nULL_AI) :: ArtificialIntelligenceInterface.ArtificialIntelligenceInterface))

-- The Java overloads of getInstance by their parameter count
class JArity_NullAIFactory_getInstance f_ where
    getInstance :: f_
instance (JavaObjectClass this_, a1 ~ (ABHashtable.ABHashtable), a2 ~ (AllBinaryLayer.AllBinaryLayer), a3 ~ (GameInput.GameInput), r_ ~ (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)) => JArity_NullAIFactory_getInstance (this_ -> a1 -> a2 -> a3 -> IO r_) where
    getInstance = getInstance_j3
instance (r_ ~ (ArtificialIntelligenceInterface.ArtificialIntelligenceInterface)) => JArity_NullAIFactory_getInstance (IO r_) where
    getInstance = getInstance_j0


