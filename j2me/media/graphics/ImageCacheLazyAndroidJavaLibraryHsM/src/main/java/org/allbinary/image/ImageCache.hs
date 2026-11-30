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
-- package org.allbinary.image
module ImageCache (module ImageCache, module ImageCacheBase) where

import ImageCacheBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, get_j3, get_j3_super, get_j3_impl, get, get_j1, get_j1_super, get_j1_impl, get, getIndex, getIndex_super, getIndex_impl, createImage, createImage_super, createImage_impl, isLazy, isLazy_super, isLazy_impl, nULL_IMAGE_CACHE, logUtil, commonStrings, systemWrapper, tsUtil)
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
import qualified Thread -- same package or java.lang
import qualified Any -- same package or java.lang
import qualified ABHashtable -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified InputStream -- java.io.InputStream
import qualified Image -- javax.microedition.lcdui.Image
import qualified NullImage -- javax.microedition.lcdui.NullImage
import qualified TsUtil -- org.allbinary.TsUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil
import qualified GDResources -- org.allbinary.game.gd.resource.GDResources
import qualified ABSystemWrapper -- org.allbinary.logic.ABSystemWrapper
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified Memory -- org.allbinary.system.Memory
import qualified ImageCacheBase

default (Int, Int64, Double)

data ImageCache = ImageCache
    { header_ :: JavaHeader
    , base :: ImageCacheBase.ImageCacheBase
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , systemWrapper :: IORef (ABSystemWrapper.ABSystemWrapper)
    , tsUtil :: IORef (TsUtil.TsUtil)
    }

instance JavaNull ImageCache where
    javaNull = javaNullRecord "ImageCache"

instance JavaEquals ImageCache where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ImageCache where
    (==) = jrecordEquals

instance JavaObjectClass ImageCache where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.image.ImageCache"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ImageCacheBase.ImageCacheBase) a => JavaFieldOf.JFieldOf n ImageCache a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" ImageCache a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ImageCache a where
    jfieldOf object = object.commonStrings

instance (a ~ (ABSystemWrapper.ABSystemWrapper)) => JavaFieldOf.JFieldOf "systemWrapper" ImageCache a where
    jfieldOf object = object.systemWrapper

instance (a ~ (TsUtil.TsUtil)) => JavaFieldOf.JFieldOf "tsUtil" ImageCache a where
    jfieldOf object = object.tsUtil

nULL_IMAGE_CACHE :: ImageCache
{-# NOINLINE nULL_IMAGE_CACHE #-}
nULL_IMAGE_CACHE = unsafePerformIO ((new_))

newRecord_ :: IO ImageCache
newRecord_ = do
    base <- ImageCacheBase.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    systemWrapper <- newIORef javaNull
    tsUtil <- newIORef javaNull
    let this = ImageCache header_ base logUtil commonStrings systemWrapper tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "get" (\() -> get_j3_impl this)
    jregisterMethod header_ "get_1" (\() -> get_j1_impl this)
    jregisterMethod header_ "getIndex" (\() -> getIndex_impl this)
    jregisterMethod header_ "createImage_2" (\() -> createImage_impl this)
    jregisterMethod header_ "isLazy" (\() -> isLazy_impl this)
    pure this

initFields_ :: ImageCache -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    jset this.systemWrapper =<< (ABSystemWrapper.getInstance)
    jset this.tsUtil =<< (TsUtil.getInstance)
    pure ()

new_ :: IO ImageCache
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ImageCache -> IO ()
init_ this = do
        ImageCacheBase.init_ this.base
        initFields_ this
        pure ()
        pure ()


-- throws Exception
get_j3 :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Image.Image)
get_j3 object_ a1 a2 a3 = jmethod object_ "get" (\() -> (get_j3_impl (javaCast object_ :: ImageCache))) () a1 a2 a3

get_j3_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Image.Image)
get_j3_super object_ a1 a2 a3 = (get_j3_impl (javaCast object_ :: ImageCache)) a1 a2 a3

get_j3_impl :: ImageCache -> String -> Int -> Int -> IO (Image.Image)
get_j3_impl this caller width height = do
        foundIndex <- newIORef =<< (ImageCacheBase.getIndexWH this width height)
        image <- newIORef =<< (ImageCacheBase.getFromAvailable this (jget foundIndex) width height)
        when ((jget image) == NullImage.nULL_IMAGE) $ do
            jset (JavaFieldOf.jfieldOf @"volume" (this)) (((jget (JavaFieldOf.jfieldOf @"volume" (this))) + (width * height)))
            when ((jget (JavaFieldOf.jfieldOf @"volume" (this))) > 32000) $ do
                Control.Monad.void (TsUtil.gc ((jget (this).tsUtil)))
                jset (JavaFieldOf.jfieldOf @"volume" (this)) (0)
            assignedValue <- (ImageCacheBase.createImage this caller width height)
            jset image (assignedValue)
            when ((jget foundIndex) == (Prelude.negate 1)) $ do
                jset foundIndex ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this))))
                jsetIndex ((jget (JavaFieldOf.jfieldOf @"widths" (this)))) ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this)))) (width)
                jsetIndex ((jget (JavaFieldOf.jfieldOf @"heights" (this)))) ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this)))) (height)
                jset (JavaFieldOf.jfieldOf @"nextIndex" (this)) ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this))) + 1)
            Control.Monad.void (BasicArrayList.add ((jindex ((jget (JavaFieldOf.jfieldOf @"listOfList" (this)))) ((jget foundIndex)))) (jget image))
        jpure ((jget image))


-- throws Exception
get_j1 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Image.Image)
get_j1 object_ a1 = jmethod object_ "get_1" (\() -> (get_j1_impl (javaCast object_ :: ImageCache))) () (jtoObject a1)

get_j1_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Image.Image)
get_j1_super object_ a1 = (get_j1_impl (javaCast object_ :: ImageCache)) (jtoObject a1)

get_j1_impl :: ImageCache -> JavaObject -> IO (Image.Image)
get_j1_impl this keyObject_ = do
        let key = jtoObject keyObject_
        resourceUtil <- (ResourceUtil.getInstance)
        resourceId <- (ResourceUtil.getResourceId resourceUtil (javaCast key :: String))
        image <- newIORef =<< (ImageCacheBase.getImage this resourceId)
        when ((jget image) == NullImage.nULL_IMAGE) $ do
            inputStream <- jpure (javaNull)
            Control.Exception.handle (\(e :: JavaException) -> do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Exception: Trying Again After GC" this (jget ((jget (this).commonStrings)).gET) e)
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "InputStream: "))) (jio (InputStream.toString inputStream))))))) this (jget ((jget (this).commonStrings)).gET))
                Control.Monad.void (TsUtil.gc ((jget (this).tsUtil)))
                Control.Monad.void (TsUtil.gc ((jget (this).tsUtil)))
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (Memory.getInfo)) this (jget ((jget (this).commonStrings)).gET))
                Control.Monad.void (threadDelay (Prelude.fromIntegral 100 * 1000))
                assignedValue <- (ImageCache.createImage this key inputStream)
                jset image (assignedValue)
                ) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (Memory.getInfo)) this (jget ((jget (this).commonStrings)).gET))
                assignedValue <- (ImageCache.createImage this key inputStream)
                jset image (assignedValue)
            Control.Monad.void (ABHashtable.put ((jget (JavaFieldOf.jfieldOf @"hashtable" (this)))) resourceId (jget image))
        jpure ((jget image))

-- The Java overloads of get by their parameter count
class JArity_ImageCache_get f_ where
    get :: f_
instance (JavaObjectClass this_, a1 ~ (String), a2 ~ (Int), a3 ~ (Int), r_ ~ (Image.Image)) => JArity_ImageCache_get (this_ -> a1 -> a2 -> a3 -> IO r_) where
    get = get_j3
instance (JavaObjectClass this_, JavaObjectClass o1, r_ ~ (Image.Image)) => JArity_ImageCache_get (this_ -> o1 -> IO r_) where
    get = get_j1


getIndex :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Int)
getIndex object_ a1 = jmethod object_ "getIndex" (\() -> (getIndex_impl (javaCast object_ :: ImageCache))) () (jtoObject a1)

getIndex_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Int)
getIndex_super object_ a1 = (getIndex_impl (javaCast object_ :: ImageCache)) (jtoObject a1)

getIndex_impl :: ImageCache -> JavaObject -> IO (Int)
getIndex_impl this keyObject_ = do
    let key = jtoObject keyObject_
    javaCatchReturn $ do
        gdResources <- (GDResources.getInstance)
        resourceStringArray <- jpure ((jget (gdResources).resourceStringArray))
        size <- jpure ((jlength resourceStringArray))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            when ((jtoObject (jindex resourceStringArray (index))) == (jtoObject key)) $ do
                javaReturn (index :: Int)
        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "unable to find key: "))) (jio (StringUtil.toString ((jio (StringUtil.getInstance))) key))))))) this (jget ((jget (this).commonStrings)).rUN))
        javaThrow ((JavaException "RuntimeException" ""))


-- throws Exception
createImage :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> InputStream.InputStream -> IO (Image.Image)
createImage object_ a1 a2 = jmethod object_ "createImage_2" (\() -> (createImage_impl (javaCast object_ :: ImageCache))) () (jtoObject a1) a2

createImage_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> InputStream.InputStream -> IO (Image.Image)
createImage_super object_ a1 a2 = (createImage_impl (javaCast object_ :: ImageCache)) (jtoObject a1) a2

createImage_impl :: ImageCache -> JavaObject -> InputStream.InputStream -> IO (Image.Image)
createImage_impl this keyObject_ inputStream = do
        let key = jtoObject keyObject_
        (Image.createImageLater (javaCast key :: String) (Prelude.negate 1) (Prelude.negate 1))


isLazy :: (JavaObjectClass this_) => this_ -> IO (Bool)
isLazy object_ = jmethod object_ "isLazy" (\() -> (isLazy_impl (javaCast object_ :: ImageCache))) ()

isLazy_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isLazy_super object_ = (isLazy_impl (javaCast object_ :: ImageCache))

isLazy_impl :: ImageCache -> IO (Bool)
isLazy_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))


