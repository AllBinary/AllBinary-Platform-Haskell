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
-- package org.allbinary.business.advertisement.thumbnail
module AdvertisementThumbnail where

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
import qualified TwoDimensionalConstraintInterface -- org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface
import qualified AdvertisementThumbnailInterface

default (Int, Int64, Double)

-- implements AdvertisementThumbnailInterface
data AdvertisementThumbnail = AdvertisementThumbnail
    { header_ :: JavaHeader
    , imageFileName :: IORef (String)
    , imageUrl :: IORef (String)
    , constraint :: IORef (TwoDimensionalConstraintInterface.TwoDimensionalConstraintInterface)
    }

instance JavaNull AdvertisementThumbnail where
    javaNull = javaNullRecord "AdvertisementThumbnail"

instance JavaEquals AdvertisementThumbnail where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq AdvertisementThumbnail where
    (==) = jrecordEquals

instance JavaObjectClass AdvertisementThumbnail where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnail"

instance (a ~ (String)) => JavaFieldOf.JFieldOf "imageFileName" AdvertisementThumbnail a where
    jfieldOf object = object.imageFileName

instance (a ~ (String)) => JavaFieldOf.JFieldOf "imageUrl" AdvertisementThumbnail a where
    jfieldOf object = object.imageUrl

instance (a ~ (TwoDimensionalConstraintInterface.TwoDimensionalConstraintInterface)) => JavaFieldOf.JFieldOf "constraint" AdvertisementThumbnail a where
    jfieldOf object = object.constraint

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO AdvertisementThumbnail
newRecord_ = do
    header_ <- newJavaHeader
    imageFileName <- newIORef ""
    imageUrl <- newIORef ""
    constraint <- newIORef javaNull
    let this = AdvertisementThumbnail header_ imageFileName imageUrl constraint
    jregisterLevel header_ this
    AdvertisementThumbnailInterface.registerInterface_ header_
    jregisterMethod header_ "getFileName" (\() -> getFileName_impl this)
    jregisterMethod header_ "getUrl" (\() -> getUrl_impl this)
    jregisterMethod header_ "getTwoDimensionalConstraint" (\() -> getTwoDimensionalConstraint_impl this)
    pure this

initFields_ :: AdvertisementThumbnail -> IO ()
initFields_ this = do
    pure ()

new_ :: IO AdvertisementThumbnail
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: AdvertisementThumbnail -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getFileName :: (JavaObjectClass this_) => this_ -> IO (String)
getFileName object_ = jmethod object_ "getFileName" (\() -> (getFileName_impl (javaCast object_ :: AdvertisementThumbnail))) ()

getFileName_super :: (JavaObjectClass this_) => this_ -> IO (String)
getFileName_super object_ = (getFileName_impl (javaCast object_ :: AdvertisementThumbnail))

getFileName_impl :: AdvertisementThumbnail -> IO (String)
getFileName_impl this = do
        jpure ((jget (this).imageFileName))


getUrl :: (JavaObjectClass this_) => this_ -> IO (String)
getUrl object_ = jmethod object_ "getUrl" (\() -> (getUrl_impl (javaCast object_ :: AdvertisementThumbnail))) ()

getUrl_super :: (JavaObjectClass this_) => this_ -> IO (String)
getUrl_super object_ = (getUrl_impl (javaCast object_ :: AdvertisementThumbnail))

getUrl_impl :: AdvertisementThumbnail -> IO (String)
getUrl_impl this = do
        jpure ((jget (this).imageUrl))


getTwoDimensionalConstraint :: (JavaObjectClass this_) => this_ -> IO (TwoDimensionalConstraintInterface.TwoDimensionalConstraintInterface)
getTwoDimensionalConstraint object_ = jmethod object_ "getTwoDimensionalConstraint" (\() -> (getTwoDimensionalConstraint_impl (javaCast object_ :: AdvertisementThumbnail))) ()

getTwoDimensionalConstraint_super :: (JavaObjectClass this_) => this_ -> IO (TwoDimensionalConstraintInterface.TwoDimensionalConstraintInterface)
getTwoDimensionalConstraint_super object_ = (getTwoDimensionalConstraint_impl (javaCast object_ :: AdvertisementThumbnail))

getTwoDimensionalConstraint_impl :: AdvertisementThumbnail -> IO (TwoDimensionalConstraintInterface.TwoDimensionalConstraintInterface)
getTwoDimensionalConstraint_impl this = do
        jpure ((jget (this).constraint))


