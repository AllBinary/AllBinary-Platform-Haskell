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
-- package org.allbinary.logic.visual.transform
module StoreTransformer (module StoreTransformer, module BasicTransformer) where

import BasicTransformer hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15)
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
import qualified URIResolver -- javax.xml.transform.URIResolver
import qualified BasicUriResolver -- org.allbinary.data.tree.dom.BasicUriResolver
import qualified StoreUriResolver -- org.allbinary.data.tree.dom.StoreUriResolver
import qualified AbeClientInformationInterface -- org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified BasicTransformer

default (Int, Int64, Double)

data StoreTransformer = StoreTransformer
    { header_ :: JavaHeader
    , base :: BasicTransformer.BasicTransformer
    }

instance JavaNull StoreTransformer where
    javaNull = javaNullRecord "StoreTransformer"

instance JavaEquals StoreTransformer where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreTransformer where
    (==) = jrecordEquals

instance JavaObjectClass StoreTransformer where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.visual.transform.StoreTransformer"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicTransformer.BasicTransformer) a => JavaFieldOf.JFieldOf n StoreTransformer a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO StoreTransformer
newRecord_ = do
    base <- BasicTransformer.newRecord_
    let header_ = base.header_
    let this = StoreTransformer header_ base
    jregisterLevel header_ this
    pure this

initFields_ :: StoreTransformer -> IO ()
initFields_ this = do
    pure ()

new_2 :: AbeClientInformationInterface.AbeClientInformationInterface -> TransformInfoInterface.TransformInfoInterface -> IO StoreTransformer
new_2 abeClientInformation transformInfoInterface = do
    this <- newRecord_
    init_2 this abeClientInformation transformInfoInterface
    pure this

init_2 :: StoreTransformer -> AbeClientInformationInterface.AbeClientInformationInterface -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_2 this abeClientInformation transformInfoInterface = do
        BasicTransformer.init_2 this.base (abeClientInformation) (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (BasicTransformer.setURIResolver this (javaCast (jio (StoreUriResolver.new_2 (jio (BasicTransformer.getTransformInfoInterface this)) (javaCast (jio (BasicTransformer.getURIResolver this)) :: BasicUriResolver.BasicUriResolver))) :: URIResolver.URIResolver))
        pure ()


