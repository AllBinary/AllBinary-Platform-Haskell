{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2025 AllBinary 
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
-- package org.allbinary.graphics.opengles
module OrthogonalLightingOpenGLProcessorFactory where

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
import qualified NullOpenGLProcessorFactory -- same package or java.lang
import qualified OpenGLProcessor -- same package or java.lang

default (Int, Int64, Double)

data OrthogonalLightingOpenGLProcessorFactory = OrthogonalLightingOpenGLProcessorFactory
    { header_ :: JavaHeader
    , sceneLightingOrthogonalModeOpenGLProcessor :: IORef (OpenGLProcessor.OpenGLProcessor)
    , sceneLightsOrthogonalModeOpenGLProcessor :: IORef (OpenGLProcessor.OpenGLProcessor)
    }

instance JavaNull OrthogonalLightingOpenGLProcessorFactory where
    javaNull = javaNullRecord "OrthogonalLightingOpenGLProcessorFactory"

instance JavaEquals OrthogonalLightingOpenGLProcessorFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OrthogonalLightingOpenGLProcessorFactory where
    (==) = jrecordEquals

instance JavaObjectClass OrthogonalLightingOpenGLProcessorFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory"

instance (a ~ (OpenGLProcessor.OpenGLProcessor)) => JavaFieldOf.JFieldOf "sceneLightingOrthogonalModeOpenGLProcessor" OrthogonalLightingOpenGLProcessorFactory a where
    jfieldOf object = object.sceneLightingOrthogonalModeOpenGLProcessor

instance (a ~ (OpenGLProcessor.OpenGLProcessor)) => JavaFieldOf.JFieldOf "sceneLightsOrthogonalModeOpenGLProcessor" OrthogonalLightingOpenGLProcessorFactory a where
    jfieldOf object = object.sceneLightsOrthogonalModeOpenGLProcessor

instance_ :: OrthogonalLightingOpenGLProcessorFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO OrthogonalLightingOpenGLProcessorFactory
newRecord_ = do
    header_ <- newJavaHeader
    sceneLightingOrthogonalModeOpenGLProcessor <- newIORef javaNull
    sceneLightsOrthogonalModeOpenGLProcessor <- newIORef javaNull
    let this = OrthogonalLightingOpenGLProcessorFactory header_ sceneLightingOrthogonalModeOpenGLProcessor sceneLightsOrthogonalModeOpenGLProcessor
    jregisterLevel header_ this
    pure this

initFields_ :: OrthogonalLightingOpenGLProcessorFactory -> IO ()
initFields_ this = do
    jset this.sceneLightingOrthogonalModeOpenGLProcessor =<< (NullOpenGLProcessorFactory.getInstance)
    jset this.sceneLightsOrthogonalModeOpenGLProcessor =<< (NullOpenGLProcessorFactory.getInstance)
    pure ()

new_ :: IO OrthogonalLightingOpenGLProcessorFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: OrthogonalLightingOpenGLProcessorFactory -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (OrthogonalLightingOpenGLProcessorFactory)
getInstance = do
        jpure (OrthogonalLightingOpenGLProcessorFactory.instance_)


