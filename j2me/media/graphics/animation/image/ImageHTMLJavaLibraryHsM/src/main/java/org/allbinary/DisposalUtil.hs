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
-- package org.allbinary
module DisposalUtil where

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
import qualified Resource -- org.eclipse.swt.graphics.Resource

default (Int, Int64, Double)

data DisposalUtil = DisposalUtil
    { header_ :: JavaHeader
    }

instance JavaNull DisposalUtil where
    javaNull = javaNullRecord "DisposalUtil"

instance JavaEquals DisposalUtil where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq DisposalUtil where
    (==) = jrecordEquals

instance JavaObjectClass DisposalUtil where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.DisposalUtil"

instance_ :: DisposalUtil
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO DisposalUtil
newRecord_ = do
    header_ <- newJavaHeader
    let this = DisposalUtil header_
    jregisterLevel header_ this
    jregisterMethod header_ "dispose" (\() -> dispose_impl this)
    pure this

initFields_ :: DisposalUtil -> IO ()
initFields_ this = do
    pure ()

new_ :: IO DisposalUtil
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: DisposalUtil -> IO ()
init_ this = do
    initFields_ this


getInstance :: IO (DisposalUtil)
getInstance = do
        jpure (DisposalUtil.instance_)


dispose :: (JavaObjectClass this_) => this_ -> Resource.Resource -> IO (())
dispose object_ a1 = jmethod object_ "dispose" (\() -> (dispose_impl (javaCast object_ :: DisposalUtil))) () a1

dispose_super :: (JavaObjectClass this_) => this_ -> Resource.Resource -> IO (())
dispose_super object_ a1 = (dispose_impl (javaCast object_ :: DisposalUtil)) a1

dispose_impl :: DisposalUtil -> Resource.Resource -> IO (())
dispose_impl this resource = do
        when (Prelude.not (jio (Resource.isDisposed resource))) $ do
            Control.Monad.void (Resource.dispose resource)
        pure ()


