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

import ImageCacheBase hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, addListener, addListener_super, addListener_impl, getIndex, getIndex_super, getIndex_impl, get, get_super, get_impl, getWithKey, getWithKey_super, getWithKey_impl, loadImageForAnimation, loadImageForAnimation_super, loadImageForAnimation_impl, progressEnded, progressEnded_super, progressEnded_impl, runTask, runTask_super, runTask_impl, isLazy, isLazy_super, isLazy_impl, nULL_IMAGE_CACHE, commonStrings, tsUtil)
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
import qualified Any -- same package or java.lang
import qualified Thread -- same package or java.lang
import qualified LogUtil -- same package or java.lang
import qualified ABHashtable -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified InputStream -- java.io.InputStream
import qualified Image -- javax.microedition.lcdui.Image
import qualified NullImage -- javax.microedition.lcdui.NullImage
import qualified J2MEUtil -- org.allbinary.J2MEUtil
import qualified TsUtil -- org.allbinary.TsUtil
import qualified ResourceUtil -- org.allbinary.data.resource.ResourceUtil
import qualified GDResources -- org.allbinary.game.gd.resource.GDResources
import qualified ABSystemWrapper -- org.allbinary.logic.ABSystemWrapper
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Memory -- org.allbinary.system.Memory
import qualified ImageCacheBase

default (Int, Int64, Double)

data ImageCache = ImageCache
    { header_ :: JavaHeader
    , base :: ImageCacheBase.ImageCacheBase
    , commonStrings :: IORef (CommonStrings.CommonStrings)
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

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" ImageCache a where
    jfieldOf object = object.commonStrings

instance (a ~ (TsUtil.TsUtil)) => JavaFieldOf.JFieldOf "tsUtil" ImageCache a where
    jfieldOf object = object.tsUtil

nULL_IMAGE_CACHE :: ImageCache
{-# NOINLINE nULL_IMAGE_CACHE #-}
nULL_IMAGE_CACHE = unsafePerformIO ((new_))

newRecord_ :: IO ImageCache
newRecord_ = do
    base <- ImageCacheBase.newRecord_
    let header_ = base.header_
    commonStrings <- newIORef javaNull
    tsUtil <- newIORef javaNull
    let this = ImageCache header_ base commonStrings tsUtil
    jregisterLevel header_ this
    jregisterMethod header_ "addListener" (\() -> addListener_impl this)
    jregisterMethod header_ "getIndex" (\() -> getIndex_impl this)
    jregisterMethod header_ "get" (\() -> get_impl this)
    jregisterMethod header_ "getWithKey" (\() -> getWithKey_impl this)
    jregisterMethod header_ "loadImageForAnimation" (\() -> loadImageForAnimation_impl this)
    jregisterMethod header_ "progressEnded" (\() -> progressEnded_impl this)
    jregisterMethod header_ "runTask" (\() -> runTask_impl this)
    jregisterMethod header_ "isLazy" (\() -> isLazy_impl this)
    pure this

initFields_ :: ImageCache -> IO ()
initFields_ this = do
    jset this.commonStrings =<< (CommonStrings.getInstance)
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


addListener :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (())
addListener object_ a1 = jmethod object_ "addListener" (\() -> (addListener_impl (javaCast object_ :: ImageCache))) () (jtoObject a1)

addListener_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (())
addListener_super object_ a1 = (addListener_impl (javaCast object_ :: ImageCache)) (jtoObject a1)

addListener_impl :: ImageCache -> JavaObject -> IO (())
addListener_impl this rendererObject_ = do
        let renderer = jtoObject rendererObject_
        pure ()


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
        Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "unable to find key: "))) (jio (StringUtil.toString ((jio (StringUtil.getInstance))) key))))))) this (jget ((jget (this).commonStrings)).rUN))
        javaThrow ((JavaException "RuntimeException" ""))


-- throws Exception
get :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Image.Image)
get object_ a1 a2 a3 = jmethod object_ "get" (\() -> (get_impl (javaCast object_ :: ImageCache))) () a1 a2 a3

get_super :: (JavaObjectClass this_) => this_ -> String -> Int -> Int -> IO (Image.Image)
get_super object_ a1 a2 a3 = (get_impl (javaCast object_ :: ImageCache)) a1 a2 a3

get_impl :: ImageCache -> String -> Int -> Int -> IO (Image.Image)
get_impl this caller width height = do
        foundIndex <- newIORef =<< (ImageCacheBase.getIndexWH this width height)
        image <- newIORef =<< (ImageCacheBase.getFromAvailable this (jget foundIndex) width height)
        when ((jget image) == NullImage.nULL_IMAGE) $ do
            jset (JavaFieldOf.jfieldOf @"volume" (this)) (((jget (JavaFieldOf.jfieldOf @"volume" (this))) + (width * height)))
            when ((jget (JavaFieldOf.jfieldOf @"volume" (this))) > 32000) $ do
                Control.Monad.void (TsUtil.gc ((jget (this).tsUtil)))
                jset (JavaFieldOf.jfieldOf @"volume" (this)) (0)
            assignedValue <- (ImageCacheBase.createImage this caller width height)
            jset image (assignedValue)
            widths <- jpure ((jget (JavaFieldOf.jfieldOf @"widths" (this))))
            when ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this))) > ((jlength widths) - 1)) $ do
                when ((jget foundIndex) == (Prelude.negate 1)) $ do
                    jset foundIndex ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this))))
                    jsetIndex widths ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this)))) (width)
                    jsetIndex ((jget (JavaFieldOf.jfieldOf @"heights" (this)))) ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this)))) (height)
                    jset (JavaFieldOf.jfieldOf @"nextIndex" (this)) ((jget (JavaFieldOf.jfieldOf @"nextIndex" (this))) + 1)
                Control.Monad.void (BasicArrayList.add ((jindex ((jget (JavaFieldOf.jfieldOf @"listOfList" (this)))) ((jget foundIndex)))) (jget image))
        jpure ((jget image))


-- throws Exception
getWithKey :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Image.Image)
getWithKey object_ a1 = jmethod object_ "getWithKey" (\() -> (getWithKey_impl (javaCast object_ :: ImageCache))) () (jtoObject a1)

getWithKey_super :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (Image.Image)
getWithKey_super object_ a1 = (getWithKey_impl (javaCast object_ :: ImageCache)) (jtoObject a1)

getWithKey_impl :: ImageCache -> JavaObject -> IO (Image.Image)
getWithKey_impl this keyObject_ = do
        let key = jtoObject keyObject_
        image <- newIORef =<< (ImageCacheBase.getImage this key)
        when ((jget image) == NullImage.nULL_IMAGE) $ do
            resourceUtil <- (ResourceUtil.getInstance)
            resourceInputStream <- (ResourceUtil.getResourceAsStream resourceUtil (javaCast key :: String))
            when (resourceInputStream == javaNull) $ do
                javaThrow ((JavaException "RuntimeException" (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "Image resource is not available for key: "))) (jio (StringUtil.toString ((jio (StringUtil.getInstance))) key)))))))))
            Control.Exception.handle (\(e :: JavaException) -> do
                Control.Monad.void (LogUtil.put ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) "Exception: Trying Again After GC" this (jget ((jget (this).commonStrings)).gET) e)
                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "InputStream: "))) (jio (StringUtil.toString ((jio (StringUtil.getInstance))) resourceInputStream))))))) this (jget ((jget (this).commonStrings)).gET))
                Control.Monad.void (TsUtil.gc ((jget (this).tsUtil)))
                Control.Monad.void (TsUtil.gc ((jget (this).tsUtil)))
                Control.Monad.void (LogUtil.putF ((jget (JavaFieldOf.jfieldOf @"logUtil" (this)))) (jio (Memory.getInfo)) this (jget ((jget (this).commonStrings)).gET))
                Control.Monad.void (threadDelay (Prelude.fromIntegral 100 * 1000))
                assignedValue <- (ImageCacheBase.createImageFromInputStream this key resourceInputStream)
                jset image (assignedValue)
                ) $ do
                assignedValue <- (ImageCacheBase.createImageFromInputStream this key resourceInputStream)
                jset image (assignedValue)
            if (jio (J2MEUtil.isHTML)) then do
                pure ()
            else do
                Control.Monad.void (InputStream.close resourceInputStream)
            Control.Monad.void (ABHashtable.put ((jget (JavaFieldOf.jfieldOf @"hashtable" (this)))) key (jget image))
        jpure ((jget image))


-- throws Exception
loadImageForAnimation :: (JavaObjectClass this_) => this_ -> IO (())
loadImageForAnimation object_ = jmethod object_ "loadImageForAnimation" (\() -> (loadImageForAnimation_impl (javaCast object_ :: ImageCache))) ()

loadImageForAnimation_super :: (JavaObjectClass this_) => this_ -> IO (())
loadImageForAnimation_super object_ = (loadImageForAnimation_impl (javaCast object_ :: ImageCache))

loadImageForAnimation_impl :: ImageCache -> IO (())
loadImageForAnimation_impl this = do
        pure ()


progressEnded :: (JavaObjectClass this_) => this_ -> IO (())
progressEnded object_ = jmethod object_ "progressEnded" (\() -> (progressEnded_impl (javaCast object_ :: ImageCache))) ()

progressEnded_super :: (JavaObjectClass this_) => this_ -> IO (())
progressEnded_super object_ = (progressEnded_impl (javaCast object_ :: ImageCache))

progressEnded_impl :: ImageCache -> IO (())
progressEnded_impl this = do
        pure ()


runTask :: (JavaObjectClass this_) => this_ -> IO (())
runTask object_ = jmethod object_ "runTask" (\() -> (runTask_impl (javaCast object_ :: ImageCache))) ()

runTask_super :: (JavaObjectClass this_) => this_ -> IO (())
runTask_super object_ = (runTask_impl (javaCast object_ :: ImageCache))

runTask_impl :: ImageCache -> IO (())
runTask_impl this = do
        pure ()


isLazy :: (JavaObjectClass this_) => this_ -> IO (Bool)
isLazy object_ = jmethod object_ "isLazy" (\() -> (isLazy_impl (javaCast object_ :: ImageCache))) ()

isLazy_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isLazy_super object_ = (isLazy_impl (javaCast object_ :: ImageCache))

isLazy_impl :: ImageCache -> IO (Bool)
isLazy_impl this = do
        jpure (False)


