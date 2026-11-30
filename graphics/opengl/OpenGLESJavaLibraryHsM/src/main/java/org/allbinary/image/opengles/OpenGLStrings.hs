{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.image.opengles
module OpenGLStrings where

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

default (Int, Int64, Double)

data OpenGLStrings = OpenGLStrings
    { header_ :: JavaHeader
    , gL_ERROR_LABEL :: IORef (String)
    , sET :: IORef (String)
    }

instance JavaNull OpenGLStrings where
    javaNull = javaNullRecord "OpenGLStrings"

instance JavaEquals OpenGLStrings where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq OpenGLStrings where
    (==) = jrecordEquals

instance JavaObjectClass OpenGLStrings where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.opengles.OpenGLStrings"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "gL_ERROR_LABEL" OpenGLStrings a where
    jfieldOf object = object.gL_ERROR_LABEL

instance (a ~ (String)) => JavaFieldOf.JFieldOf "sET" OpenGLStrings a where
    jfieldOf object = object.sET

instance_ :: OpenGLStrings
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO OpenGLStrings
newRecord_ = do
    header_ <- newJavaHeader
    gL_ERROR_LABEL <- newIORef ""
    sET <- newIORef ""
    let this = OpenGLStrings header_ gL_ERROR_LABEL sET
    jregisterLevel header_ this
    pure this

initFields_ :: OpenGLStrings -> IO ()
initFields_ this = do
    jset this.gL_ERROR_LABEL ("GLError: ")
    jset this.sET ("set(GL10)")
    pure ()

new_ :: IO OpenGLStrings
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: OpenGLStrings -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (OpenGLStrings)
getInstance = do
        jpure (OpenGLStrings.instance_)


