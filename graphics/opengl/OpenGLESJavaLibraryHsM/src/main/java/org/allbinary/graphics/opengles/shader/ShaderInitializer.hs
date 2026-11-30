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
-- package org.allbinary.graphics.opengles.shader
module ShaderInitializer where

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
import qualified Shader -- same package or java.lang
import qualified GL10 -- javax.microedition.khronos.opengles.GL10
import qualified CommonStrings -- org.allbinary.string.CommonStrings

default (Int, Int64, Double)

data ShaderInitializer = ShaderInitializer
    { header_ :: JavaHeader
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    }

instance JavaNull ShaderInitializer where
    javaNull = javaNullRecord "ShaderInitializer"

instance JavaEquals ShaderInitializer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ShaderInitializer where
    (==) = jrecordEquals

instance JavaObjectClass ShaderInitializer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.opengles.shader.ShaderInitializer"

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ShaderInitializer a where
    jfieldOf object = object.commonStrings

instance_ :: ShaderInitializer
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ShaderInitializer
newRecord_ = do
    header_ <- newJavaHeader
    commonStrings <- newIORef javaNull
    let this = ShaderInitializer header_ commonStrings
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    pure this

initFields_ :: ShaderInitializer -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO ShaderInitializer
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ShaderInitializer -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (ShaderInitializer)
getInstance = do
        jpure (ShaderInitializer.instance_)


init :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> JavaArray (Shader.Shader) -> JavaArray (String) -> IO (Int)
init object_ a1 a2 a3 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: ShaderInitializer))) () a1 a2 a3

init_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> JavaArray (Shader.Shader) -> JavaArray (String) -> IO (Int)
init_super object_ a1 a2 a3 = (init_impl (javaCast object_ :: ShaderInitializer)) a1 a2 a3

init_impl :: ShaderInitializer -> GL10.GL10 -> JavaArray (Shader.Shader) -> JavaArray (String) -> IO (Int)
init_impl this gl shader attributeArray = do
        jpure ((Prelude.negate 1))


