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
-- package org.allbinary.data.tree.dom
module ToDomHelper where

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
import qualified StringUtil -- org.allbinary.logic.string.StringUtil

default (Int, Int64, Double)

data ToDomHelper = ToDomHelper
    { header_ :: JavaHeader
    }

instance JavaNull ToDomHelper where
    javaNull = javaNullRecord "ToDomHelper"

instance JavaEquals ToDomHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ToDomHelper where
    (==) = jrecordEquals

instance JavaObjectClass ToDomHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tree.dom.ToDomHelper"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO ToDomHelper
newRecord_ = do
    header_ <- newJavaHeader
    let this = ToDomHelper header_
    jregisterLevel header_ this
    pure this

initFields_ :: ToDomHelper -> IO ()
initFields_ this = do
    pure ()

new_ :: IO ToDomHelper
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ToDomHelper -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


convertNull :: String -> IO (String)
convertNull value = do
        value <- newIORef value
        when ((jget value) == javaNull) $ do
            jset value ((jget ((jio (StringUtil.getInstance))).nULL_STRING))
        jpure ((jget value))


