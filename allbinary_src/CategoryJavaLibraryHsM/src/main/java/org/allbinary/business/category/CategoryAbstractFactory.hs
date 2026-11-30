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
-- package org.allbinary.business.category
module CategoryAbstractFactory where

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
import qualified CategoryInterface -- same package or java.lang
import qualified Category -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified CategoryPropertiesFactory -- org.allbinary.business.category.properties.CategoryPropertiesFactory
import qualified CategoryPropertiesFactoryInterface -- org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Node -- org.w3c.dom.Node
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified CategoryFactoryInterface

default (Int, Int64, Double)

-- implements CategoryFactoryInterface
data CategoryAbstractFactory = CategoryAbstractFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    }

instance JavaNull CategoryAbstractFactory where
    javaNull = javaNullRecord "CategoryAbstractFactory"

instance JavaEquals CategoryAbstractFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CategoryAbstractFactory where
    (==) = jrecordEquals

instance JavaObjectClass CategoryAbstractFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.category.CategoryAbstractFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" CategoryAbstractFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" CategoryAbstractFactory a where
    jfieldOf object = object.commonStrings

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO CategoryAbstractFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    let this = CategoryAbstractFactory header_ logUtil commonStrings
    jregisterLevel header_ this
    CategoryFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getRootInstance" (\() -> getRootInstance_j0_impl this)
    jregisterMethod header_ "getRootInstance_1" (\() -> getRootInstance_j1_impl this)
    jregisterMethod header_ "getRootInstanceFromNode" (\() -> getRootInstanceFromNode_impl this)
    jregisterMethod header_ "getInstance_overload1" (\() -> getInstance_j1_overload1_impl this)
    jregisterMethod header_ "getInstance_3_overload1" (\() -> getInstance_j3_overload1_impl this)
    jregisterMethod header_ "getInstance_overload2" (\() -> getInstance_j1_overload2_impl this)
    jregisterMethod header_ "getInstance_3_overload2" (\() -> getInstance_j3_overload2_impl this)
    jregisterMethod header_ "getInstance_3_overload3" (\() -> getInstance_j3_overload3_impl this)
    pure this

initFields_ :: CategoryAbstractFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_ :: IO CategoryAbstractFactory
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: CategoryAbstractFactory -> IO ()
init_ this = do
        initFields_ this
        pure ()
        pure ()


getRootInstance_j0 :: (JavaObjectClass this_) => this_ -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0 object_ = jmethod object_ "getRootInstance" (\() -> (getRootInstance_j0_impl (javaCast object_ :: CategoryAbstractFactory))) ()

getRootInstance_j0_super :: (JavaObjectClass this_) => this_ -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0_super object_ = (getRootInstance_j0_impl (javaCast object_ :: CategoryAbstractFactory))

getRootInstance_j0_impl :: CategoryAbstractFactory -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0_impl this = do
        javaThrow ((JavaException "RuntimeException" ""))


getRootInstance_j1 :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1 object_ a1 = jmethod object_ "getRootInstance_1" (\() -> (getRootInstance_j1_impl (javaCast object_ :: CategoryAbstractFactory))) () a1

getRootInstance_j1_super :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1_super object_ a1 = (getRootInstance_j1_impl (javaCast object_ :: CategoryAbstractFactory)) a1

getRootInstance_j1_impl :: CategoryAbstractFactory -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1_impl this categoryAbPath = do
        javaThrow ((JavaException "RuntimeException" ""))

-- The Java overloads of getRootInstance by their parameter count
class JArity_CategoryAbstractFactory_getRootInstance f_ where
    getRootInstance :: f_
instance (JavaObjectClass this_, r_ ~ (CategoryInterface.CategoryInterface)) => JArity_CategoryAbstractFactory_getRootInstance (this_ -> IO r_) where
    getRootInstance = getRootInstance_j0
instance (JavaObjectClass this_, a1 ~ (AbPath.AbPath), r_ ~ (CategoryInterface.CategoryInterface)) => JArity_CategoryAbstractFactory_getRootInstance (this_ -> a1 -> IO r_) where
    getRootInstance = getRootInstance_j1


getRootInstanceFromNode :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode object_ a1 = jmethod object_ "getRootInstanceFromNode" (\() -> (getRootInstanceFromNode_impl (javaCast object_ :: CategoryAbstractFactory))) () a1

getRootInstanceFromNode_super :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode_super object_ a1 = (getRootInstanceFromNode_impl (javaCast object_ :: CategoryAbstractFactory)) a1

getRootInstanceFromNode_impl :: CategoryAbstractFactory -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode_impl this node = do
        javaThrow ((JavaException "RuntimeException" ""))


-- Java overloads of getInstance: calls the overload for the types of the arguments
getInstance_j1 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (CategoryInterface.CategoryInterface)
getInstance_j1 this a1
    | jisInstanceOf a1 (javaNull :: String) = getInstance_j1_overload1 this (javaCast a1 :: String)
    | jisInstanceOf a1 (javaNull :: Node.Node) = getInstance_j1_overload2 this (javaCast a1 :: Node.Node)
    | otherwise = getInstance_j1_overload2 this (javaCast a1 :: Node.Node)

getInstance_j1_overload1 :: (JavaObjectClass this_) => this_ -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j1_overload1 object_ a1 = jmethod object_ "getInstance_overload1" (\() -> (getInstance_j1_overload1_impl (javaCast object_ :: CategoryAbstractFactory))) () a1

getInstance_j1_overload1_super :: (JavaObjectClass this_) => this_ -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j1_overload1_super object_ a1 = (getInstance_j1_overload1_impl (javaCast object_ :: CategoryAbstractFactory)) a1

getInstance_j1_overload1_impl :: CategoryAbstractFactory -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j1_overload1_impl this categoryName = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getInstance(String, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this "getInstance(String)")
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 categoryName)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (Category.new_1 categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))


-- Java overloads of getInstance: calls the overload for the types of the arguments
getInstance_j3 :: (JavaObjectClass this_, JavaObjectClass o3) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> o3 -> IO (CategoryInterface.CategoryInterface)
getInstance_j3 this a1 a2 a3
    | jisInstanceOf a3 (javaNull :: String) = getInstance_j3_overload1 this a1 a2 (javaCast a3 :: String)
    | jisInstanceOf a3 (javaNull :: Node.Node) = getInstance_j3_overload2 this a1 a2 (javaCast a3 :: Node.Node)
    | jisInstanceOf a3 (javaNull :: HashMap.HashMap) = getInstance_j3_overload3 this a1 a2 (javaCast a3 :: HashMap.HashMap)
    | otherwise = getInstance_j3_overload3 this a1 a2 (javaCast a3 :: HashMap.HashMap)

getInstance_j3_overload1 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload1 object_ a1 a2 a3 = jmethod object_ "getInstance_3_overload1" (\() -> (getInstance_j3_overload1_impl (javaCast object_ :: CategoryAbstractFactory))) () a1 a2 a3

getInstance_j3_overload1_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload1_super object_ a1 a2 a3 = (getInstance_j3_overload1_impl (javaCast object_ :: CategoryAbstractFactory)) a1 a2 a3

getInstance_j3_overload1_impl :: CategoryAbstractFactory -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload1_impl this rootCategoryInterface parentCategoryInterface categoryName = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getInstance(CategoryInterface, CategoryInterface , String, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this "getInstance(CategoryInterface, CategoryInterface, String)")
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 categoryName)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (Category.new_3 rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))


getInstance_j1_overload2 :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j1_overload2 object_ a1 = jmethod object_ "getInstance_overload2" (\() -> (getInstance_j1_overload2_impl (javaCast object_ :: CategoryAbstractFactory))) () a1

getInstance_j1_overload2_super :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j1_overload2_super object_ a1 = (getInstance_j1_overload2_impl (javaCast object_ :: CategoryAbstractFactory)) a1

getInstance_j1_overload2_impl :: CategoryAbstractFactory -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j1_overload2_impl this node = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getInstance(Node, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this "getInstance(Node)")
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 node)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (Category.new_1 categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))


getInstance_j3_overload2 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload2 object_ a1 a2 a3 = jmethod object_ "getInstance_3_overload2" (\() -> (getInstance_j3_overload2_impl (javaCast object_ :: CategoryAbstractFactory))) () a1 a2 a3

getInstance_j3_overload2_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload2_super object_ a1 a2 a3 = (getInstance_j3_overload2_impl (javaCast object_ :: CategoryAbstractFactory)) a1 a2 a3

getInstance_j3_overload2_impl :: CategoryAbstractFactory -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload2_impl this rootCategoryInterface parentCategoryInterface node = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget this.commonStrings)).eXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, Node, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this "getInstance(CategoryInterface, CategoryInterface, Node)")
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 node)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (Category.new_3 rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))


getInstance_j3_overload3 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> HashMap.HashMap -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload3 object_ a1 a2 a3 = jmethod object_ "getInstance_3_overload3" (\() -> (getInstance_j3_overload3_impl (javaCast object_ :: CategoryAbstractFactory))) () a1 a2 a3

getInstance_j3_overload3_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> HashMap.HashMap -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload3_super object_ a1 a2 a3 = (getInstance_j3_overload3_impl (javaCast object_ :: CategoryAbstractFactory)) a1 a2 a3

getInstance_j3_overload3_impl :: CategoryAbstractFactory -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> HashMap.HashMap -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload3_impl this rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget this.commonStrings)).eXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, HashMap)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this "getInstance(CategoryInterface, CategoryInterface, HashMap)")
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 categoryPropertiesHashMap)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (Category.new_3 rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))

-- The Java overloads of getInstance by their parameter count
class JArity_CategoryAbstractFactory_getInstance f_ where
    getInstance :: f_
instance (JavaObjectClass this_, JavaObjectClass o1, r_ ~ (CategoryInterface.CategoryInterface)) => JArity_CategoryAbstractFactory_getInstance (this_ -> o1 -> IO r_) where
    getInstance = getInstance_j1
instance (JavaObjectClass this_, a1 ~ (CategoryInterface.CategoryInterface), a2 ~ (CategoryInterface.CategoryInterface), JavaObjectClass o3, r_ ~ (CategoryInterface.CategoryInterface)) => JArity_CategoryAbstractFactory_getInstance (this_ -> a1 -> a2 -> o3 -> IO r_) where
    getInstance = getInstance_j3


