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
-- package org.allbinary.data.tree.category
module CategoryLoaderFactory where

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
import qualified CategoryLoader -- same package or java.lang
import qualified CategoryLoaderInterface -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified CategoryModifierTree -- same package or java.lang
import qualified CategoryPrivateTree -- same package or java.lang
import qualified CategoryFactoryInterface -- org.allbinary.business.category.CategoryFactoryInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

data CategoryLoaderFactory = CategoryLoaderFactory
    { header_ :: JavaHeader
    }

instance JavaNull CategoryLoaderFactory where
    javaNull = javaNullRecord "CategoryLoaderFactory"

instance JavaEquals CategoryLoaderFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CategoryLoaderFactory where
    (==) = jrecordEquals

instance JavaObjectClass CategoryLoaderFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tree.category.CategoryLoaderFactory"

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CategoryLoaderFactory
newRecord_ = do
    header_ <- newJavaHeader
    let this = CategoryLoaderFactory header_
    jregisterLevel header_ this
    pure this

initFields_ :: CategoryLoaderFactory -> IO ()
initFields_ this = do
    pure ()

new_ :: IO CategoryLoaderFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CategoryLoaderFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getInstance :: CategoryFactoryInterface.CategoryFactoryInterface -> IO (CategoryLoaderInterface.CategoryLoaderInterface)
getInstance categoryFactoryInterface = do
    javaCatchReturn $ do
        logUtil <- (LogUtil.getInstance)
        Control.Exception.handle (\(e :: JavaException) -> do
            commonStrings <- (CommonStrings.getInstance)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put logUtil (jget (commonStrings).eXCEPTION) "CategoryNodeFactory" (jget (commonStrings).gET_INSTANCE) e)
            javaReturn ((javaNull :: CategoryLoaderInterface.CategoryLoaderInterface))
            ) $ do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: CategoryLoaderInterface.CategoryLoaderInterface) (CategoryLoader.new_1 categoryFactoryInterface))


