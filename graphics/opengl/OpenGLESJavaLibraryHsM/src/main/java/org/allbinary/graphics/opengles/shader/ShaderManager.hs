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
module ShaderManager where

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
import qualified GL10 -- javax.microedition.khronos.opengles.GL10
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList

default (Int, Int64, Double)

data ShaderManager = ShaderManager
    { header_ :: JavaHeader
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , lOAD_SHADER :: IORef (String)
    , __VERSION__ :: IORef (String)
    , gL_VERTEX_SHADER :: IORef (Int)
    , gL_FRAGMENT_SHADER :: IORef (Int)
    }

instance JavaNull ShaderManager where
    javaNull = javaNullRecord "ShaderManager"

instance JavaEquals ShaderManager where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ShaderManager where
    (==) = jrecordEquals

instance JavaObjectClass ShaderManager where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.graphics.opengles.shader.ShaderManager"

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ShaderManager a where
    jfieldOf object = object.commonStrings

instance (a ~ (String)) => JavaFieldOf.JFieldOf "lOAD_SHADER" ShaderManager a where
    jfieldOf object = object.lOAD_SHADER

instance (a ~ (String)) => JavaFieldOf.JFieldOf "__VERSION__" ShaderManager a where
    jfieldOf object = object.__VERSION__

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "gL_VERTEX_SHADER" ShaderManager a where
    jfieldOf object = object.gL_VERTEX_SHADER

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "gL_FRAGMENT_SHADER" ShaderManager a where
    jfieldOf object = object.gL_FRAGMENT_SHADER

instance_ :: ShaderManager
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_2 (Prelude.negate 1) (Prelude.negate 1)))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ShaderManager
newRecord_ = do
    header_ <- newJavaHeader
    commonStrings <- newIORef javaNull
    lOAD_SHADER <- newIORef ""
    __VERSION__ <- newIORef ""
    gL_VERTEX_SHADER <- newIORef 0
    gL_FRAGMENT_SHADER <- newIORef 0
    let this = ShaderManager header_ commonStrings lOAD_SHADER __VERSION__ gL_VERTEX_SHADER gL_FRAGMENT_SHADER
    jregisterLevel header_ this
    jregisterMethod header_ "load" (\() -> load_impl this)
    jregisterMethod header_ "loadShader" (\() -> loadShader_impl this)
    pure this

initFields_ :: ShaderManager -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.lOAD_SHADER ("loadShader")
    jset this.__VERSION__ ("__VERSION__")
    pure ()


getInstance :: IO (ShaderManager)
getInstance = do
        jpure (ShaderManager.instance_)

new_2 :: Int -> Int -> IO ShaderManager
new_2 gL_VERTEX_SHADER gL_FRAGMENT_SHADER = do
    this <- newRecord_
    init_2 this gL_VERTEX_SHADER gL_FRAGMENT_SHADER
    pure this

init_2 :: ShaderManager -> Int -> Int -> IO ()
init_2 this gL_VERTEX_SHADER gL_FRAGMENT_SHADER = do
        initFields_ this
        jset (this).gL_VERTEX_SHADER (gL_VERTEX_SHADER)
        jset (this).gL_FRAGMENT_SHADER (gL_FRAGMENT_SHADER)
        pure ()


load :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> JavaArray (String) -> Int -> IO (Int)
load object_ a1 a2 a3 a4 = jmethod object_ "load" (\() -> (load_impl (javaCast object_ :: ShaderManager))) () a1 a2 a3 a4

load_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> JavaArray (String) -> Int -> IO (Int)
load_super object_ a1 a2 a3 a4 = (load_impl (javaCast object_ :: ShaderManager)) a1 a2 a3 a4

load_impl :: ShaderManager -> GL10.GL10 -> String -> JavaArray (String) -> Int -> IO (Int)
load_impl this gl resource shaderAsStringArray shaderType = do
        jpure ((Prelude.negate 1))


loadShader :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> BasicArrayList.BasicArrayList -> Int -> IO (Int)
loadShader object_ a1 a2 a3 a4 = jmethod object_ "loadShader" (\() -> (loadShader_impl (javaCast object_ :: ShaderManager))) () a1 a2 a3 a4

loadShader_super :: (JavaObjectClass this_) => this_ -> GL10.GL10 -> String -> BasicArrayList.BasicArrayList -> Int -> IO (Int)
loadShader_super object_ a1 a2 a3 a4 = (loadShader_impl (javaCast object_ :: ShaderManager)) a1 a2 a3 a4

loadShader_impl :: ShaderManager -> GL10.GL10 -> String -> BasicArrayList.BasicArrayList -> Int -> IO (Int)
loadShader_impl this gl resource stringList shaderType = do
        jpure ((Prelude.negate 1))


