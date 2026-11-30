{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- 
-- AllBinary Open License Version 1 
-- Copyright (c) 2022 AllBinary 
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
-- package javax.microedition.lcdui
module PostLoadPlatformImage (module PostLoadPlatformImage, module PlatformImage) where

import PlatformImage hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, instance_)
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
import qualified PlatformImage

default (Int, Int64, Double)

data PostLoadPlatformImage = PostLoadPlatformImage
    { header_ :: JavaHeader
    , base :: PlatformImage.PlatformImage
    }

instance JavaNull PostLoadPlatformImage where
    javaNull = javaNullRecord "PostLoadPlatformImage"

instance JavaEquals PostLoadPlatformImage where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq PostLoadPlatformImage where
    (==) = jrecordEquals

instance JavaObjectClass PostLoadPlatformImage where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "javax.microedition.lcdui.PostLoadPlatformImage"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (PlatformImage.PlatformImage) a => JavaFieldOf.JFieldOf n PostLoadPlatformImage a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance_ :: PostLoadPlatformImage
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO PostLoadPlatformImage
newRecord_ = do
    base <- PlatformImage.newRecord_
    let header_ = base.header_
    let this = PostLoadPlatformImage header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: PostLoadPlatformImage -> IO ()
initFields_ this = do
    pure ()

new_ :: IO PostLoadPlatformImage
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: PostLoadPlatformImage -> IO ()
init_ this = do
    PlatformImage.init_ this.base
    initFields_ this


getInstance :: IO (PostLoadPlatformImage)
getInstance = do
        jpure (PostLoadPlatformImage.instance_)


