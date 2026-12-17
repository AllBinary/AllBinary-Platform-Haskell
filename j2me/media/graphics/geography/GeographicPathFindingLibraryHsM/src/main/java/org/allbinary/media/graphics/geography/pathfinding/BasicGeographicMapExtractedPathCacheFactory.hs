{-# LANGUAGE OverloadedRecordDot, ScopedTypeVariables, DuplicateRecordFields, ExtendedDefaultRules #-}
{-# LANGUAGE TypeOperators, FlexibleInstances, FlexibleContexts, DataKinds, TypeApplications, MultiParamTypeClasses, UndecidableInstances #-}
{-# OPTIONS_GHC -fno-cse -fno-full-laziness #-}
-- Generated Code Do Not Modify
-- package org.allbinary.media.graphics.geography.pathfinding
module BasicGeographicMapExtractedPathCacheFactory (module BasicGeographicMapExtractedPathCacheFactory, module BaseBasicArrayListCache) where

import BaseBasicArrayListCache hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, staticInitBody_, staticInitDone_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, new_16, new_17, new_18, new_19, new_20, init_16, init_17, init_18, init_19, init_20, getInstance, getInstance_super, getInstance_impl, init, init_super, init_impl, getPath, getPath_super, getPath_impl, release, release_super, release_impl, instance_, maxConcurrentPaths, maxPaths)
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
import qualified BaseBasicArrayListCache -- org.allbinary.logic.util.cache.BaseBasicArrayListCache
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListS -- org.allbinary.util.BasicArrayListS

default (Int, Int64, Double)

data BasicGeographicMapExtractedPathCacheFactory = BasicGeographicMapExtractedPathCacheFactory
    { header_ :: JavaHeader
    , base :: BaseBasicArrayListCache.BaseBasicArrayListCache
    , maxConcurrentPaths :: IORef (Int)
    , maxPaths :: IORef (Int)
    }

instance JavaNull BasicGeographicMapExtractedPathCacheFactory where
    javaNull = javaNullRecord "BasicGeographicMapExtractedPathCacheFactory"

instance JavaEquals BasicGeographicMapExtractedPathCacheFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicGeographicMapExtractedPathCacheFactory where
    (==) = jrecordEquals

instance JavaObjectClass BasicGeographicMapExtractedPathCacheFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathCacheFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BaseBasicArrayListCache.BaseBasicArrayListCache) a => JavaFieldOf.JFieldOf n BasicGeographicMapExtractedPathCacheFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maxConcurrentPaths" BasicGeographicMapExtractedPathCacheFactory a where
    jfieldOf object = object.maxConcurrentPaths

instance (a ~ (Int)) => JavaFieldOf.JFieldOf "maxPaths" BasicGeographicMapExtractedPathCacheFactory a where
    jfieldOf object = object.maxPaths

instance_ :: BasicGeographicMapExtractedPathCacheFactory
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

newRecord_ :: IO BasicGeographicMapExtractedPathCacheFactory
newRecord_ = do
    base <- BaseBasicArrayListCache.newRecord_
    let header_ = base.header_
    maxConcurrentPaths <- newIORef 0
    maxPaths <- newIORef 0
    let this = BasicGeographicMapExtractedPathCacheFactory header_ base maxConcurrentPaths maxPaths
    jregisterLevel header_ this
    jregisterMethod header_ "init" (\() -> init_impl this)
    jregisterMethod header_ "getPath" (\() -> getPath_impl this)
    jregisterMethod header_ "release" (\() -> release_impl this)
    pure this

initFields_ :: BasicGeographicMapExtractedPathCacheFactory -> IO ()
initFields_ this = do
    pure ()


getInstance :: IO (BasicGeographicMapExtractedPathCacheFactory)
getInstance = do
        jpure (BasicGeographicMapExtractedPathCacheFactory.instance_)

new_ :: IO BasicGeographicMapExtractedPathCacheFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BasicGeographicMapExtractedPathCacheFactory -> IO ()
init_ this = do
        BaseBasicArrayListCache.init_ this.base
        initFields_ this
        pure ()
        pure ()


init :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
init object_ a1 a2 = jmethod object_ "init" (\() -> (init_impl (javaCast object_ :: BasicGeographicMapExtractedPathCacheFactory))) () a1 a2

init_super :: (JavaObjectClass this_) => this_ -> Int -> Int -> IO (())
init_super object_ a1 a2 = (init_impl (javaCast object_ :: BasicGeographicMapExtractedPathCacheFactory)) a1 a2

init_impl :: BasicGeographicMapExtractedPathCacheFactory -> Int -> Int -> IO (())
init_impl this maxConcurrentPaths maxPaths = do
        when (maxConcurrentPaths /= (jget (this).maxConcurrentPaths)) $ do
            forM_ [maxConcurrentPaths, maxConcurrentPaths + (-1) .. (jget (this).maxConcurrentPaths)] $ \index -> javaIteration (pure ()) $ do
                Control.Monad.void (BasicArrayList.add ((jget (JavaFieldOf.jfieldOf @"list" (this)))) (jio (BasicArrayListS.new_1 maxPaths)))
            jset (this).maxConcurrentPaths (maxConcurrentPaths)
        jset (this).maxPaths (maxPaths)
        pure ()


getPath :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getPath object_ = jmethod object_ "getPath" (\() -> (getPath_impl (javaCast object_ :: BasicGeographicMapExtractedPathCacheFactory))) ()

getPath_super :: (JavaObjectClass this_) => this_ -> IO (BasicArrayList.BasicArrayList)
getPath_super object_ = (getPath_impl (javaCast object_ :: BasicGeographicMapExtractedPathCacheFactory))

getPath_impl :: BasicGeographicMapExtractedPathCacheFactory -> IO (BasicArrayList.BasicArrayList)
getPath_impl this = do
    javaCatchReturn $ do
        (BasicArrayList.size ((jget (JavaFieldOf.jfieldOf @"list" (this))))) >>= \javaGuardValue_ -> if (javaGuardValue_ > 0) then do
            javaReturn ((javaCast (jio (BasicArrayList.removeAt ((jget (JavaFieldOf.jfieldOf @"list" (this)))) 0)) :: BasicArrayList.BasicArrayList))
        else do
            javaReturn =<< (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListS.new_1 (jget (this).maxPaths)))


release :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
release object_ a1 = jmethod object_ "release" (\() -> (release_impl (javaCast object_ :: BasicGeographicMapExtractedPathCacheFactory))) () a1

release_super :: (JavaObjectClass this_) => this_ -> BasicArrayList.BasicArrayList -> IO (())
release_super object_ a1 = (release_impl (javaCast object_ :: BasicGeographicMapExtractedPathCacheFactory)) a1

release_impl :: BasicGeographicMapExtractedPathCacheFactory -> BasicArrayList.BasicArrayList -> IO (())
release_impl this list = do
        Control.Monad.void (BasicArrayList.clear list)
        Control.Monad.void (BasicArrayList.add ((jget (JavaFieldOf.jfieldOf @"list" (this)))) list)
        pure ()


