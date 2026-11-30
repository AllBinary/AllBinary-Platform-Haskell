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
-- package org.allbinary.business.category.store.theme
module StoreThemeCategoryFactory where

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
import qualified StoreThemeCategory -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified Category -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified CategoryFactoryInterface -- org.allbinary.business.category.CategoryFactoryInterface
import qualified CategoryInterface -- org.allbinary.business.category.CategoryInterface
import qualified CategoryUtil -- org.allbinary.business.category.CategoryUtil
import qualified CategoryPropertiesFactory -- org.allbinary.business.category.properties.CategoryPropertiesFactory
import qualified CategoryPropertiesFactoryInterface -- org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
import qualified RootStoreThemeCategoryPropertiesFactory -- org.allbinary.business.category.properties.root.store.theme.RootStoreThemeCategoryPropertiesFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Node -- org.w3c.dom.Node
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements CategoryFactoryInterface
data StoreThemeCategoryFactory = StoreThemeCategoryFactory
    { header_ :: JavaHeader
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , transformInfoInterface :: IORef (TransformInfoInterface.TransformInfoInterface)
    }

instance JavaNull StoreThemeCategoryFactory where
    javaNull = javaNullRecord "StoreThemeCategoryFactory"

instance JavaEquals StoreThemeCategoryFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreThemeCategoryFactory where
    (==) = jrecordEquals

instance JavaObjectClass StoreThemeCategoryFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.category.store.theme.StoreThemeCategoryFactory"

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StoreThemeCategoryFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" StoreThemeCategoryFactory a where
    jfieldOf object = object.commonStrings

instance (a ~ (TransformInfoInterface.TransformInfoInterface)) => JavaFieldOf.JFieldOf "transformInfoInterface" StoreThemeCategoryFactory a where
    jfieldOf object = object.transformInfoInterface

toString :: (JavaObjectClass this_) => this_ -> IO (String)
toString object_ = jmethod object_ "toString" (\() -> jobjectToString object_) ()

toString_super :: (JavaObjectClass this_) => this_ -> IO (String)
toString_super object_ = jobjectToString object_

newRecord_ :: IO StoreThemeCategoryFactory
newRecord_ = do
    header_ <- newJavaHeader
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    transformInfoInterface <- newIORef javaNull
    let this = StoreThemeCategoryFactory header_ logUtil commonStrings transformInfoInterface
    jregisterLevel header_ this
    CategoryFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getRootInstance" (\() -> getRootInstance_j0_impl this)
    jregisterMethod header_ "getRootInstance_1" (\() -> getRootInstance_j1_impl this)
    jregisterMethod header_ "getRootInstanceFromNode" (\() -> getRootInstanceFromNode_impl this)
    jregisterMethod header_ "getInstance_overload1" (\() -> getInstance_j2_overload1_impl this)
    jregisterMethod header_ "getInstance_3_overload1" (\() -> getInstance_j3_overload1_impl this)
    jregisterMethod header_ "getInstance_overload2" (\() -> getInstance_j2_overload2_impl this)
    jregisterMethod header_ "getInstance_3_overload2" (\() -> getInstance_j3_overload2_impl this)
    jregisterMethod header_ "getInstance_overload3" (\() -> getInstance_j2_overload3_impl this)
    jregisterMethod header_ "getInstance_3_overload3" (\() -> getInstance_j3_overload3_impl this)
    pure this

initFields_ :: StoreThemeCategoryFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO StoreThemeCategoryFactory
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: StoreThemeCategoryFactory -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        initFields_ this
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).sTART) this "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        jset (this).transformInfoInterface (transformInfoInterface)
        pure ()


getRootInstance_j0 :: (JavaObjectClass this_) => this_ -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0 object_ = jmethod object_ "getRootInstance" (\() -> (getRootInstance_j0_impl (javaCast object_ :: StoreThemeCategoryFactory))) ()

getRootInstance_j0_super :: (JavaObjectClass this_) => this_ -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0_super object_ = (getRootInstance_j0_impl (javaCast object_ :: StoreThemeCategoryFactory))

getRootInstance_j0_impl :: StoreThemeCategoryFactory -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getRootInstance()" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (RootStoreThemeCategoryPropertiesFactory.new_1 (jget (this).transformInfoInterface))) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_3 (jget (this).transformInfoInterface) categoryPropertiesFactoryInterface 0)) :: CategoryInterface.CategoryInterface))


getRootInstance_j1 :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1 object_ a1 = jmethod object_ "getRootInstance_1" (\() -> (getRootInstance_j1_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1

getRootInstance_j1_super :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1_super object_ a1 = (getRootInstance_j1_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1

getRootInstance_j1_impl :: StoreThemeCategoryFactory -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1_impl this categoryAbPath = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getRootInstance(String)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            level <- (CategoryUtil.getPathLevel categoryAbPath)
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (RootStoreThemeCategoryPropertiesFactory.new_2 (jget (this).transformInfoInterface) categoryAbPath)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_3 (jget (this).transformInfoInterface) categoryPropertiesFactoryInterface level)) :: CategoryInterface.CategoryInterface))

-- The Java overloads of getRootInstance by their parameter count
class JArity_StoreThemeCategoryFactory_getRootInstance f_ where
    getRootInstance :: f_
instance (JavaObjectClass this_, r_ ~ (CategoryInterface.CategoryInterface)) => JArity_StoreThemeCategoryFactory_getRootInstance (this_ -> IO r_) where
    getRootInstance = getRootInstance_j0
instance (JavaObjectClass this_, a1 ~ (AbPath.AbPath), r_ ~ (CategoryInterface.CategoryInterface)) => JArity_StoreThemeCategoryFactory_getRootInstance (this_ -> a1 -> IO r_) where
    getRootInstance = getRootInstance_j1


getRootInstanceFromNode :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode object_ a1 = jmethod object_ "getRootInstanceFromNode" (\() -> (getRootInstanceFromNode_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1

getRootInstanceFromNode_super :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode_super object_ a1 = (getRootInstanceFromNode_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1

getRootInstanceFromNode_impl :: StoreThemeCategoryFactory -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode_impl this node = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getRootInstance(node)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (RootStoreThemeCategoryPropertiesFactory.new_2 (jget (this).transformInfoInterface) node)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            categoryPath <- (AbPath.new_2 (jio (CategoryUtil.getNameFromNode node)) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            level <- (CategoryUtil.getPathLevel categoryPath)
            javaReturn ((javaCast (jio (StoreThemeCategory.new_4 (jget (this).transformInfoInterface) node categoryPropertiesFactoryInterface level)) :: CategoryInterface.CategoryInterface))


-- Java overloads of getInstance: calls the overload for the types of the arguments
getInstance_j2 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2 this a1 a2
    | jisInstanceOf a1 (javaNull :: String) = getInstance_j2_overload1 this (javaCast a1 :: String) a2
    | jisInstanceOf a1 (javaNull :: Node.Node) = getInstance_j2_overload2 this (javaCast a1 :: Node.Node) a2
    | jisInstanceOf a1 (javaNull :: HashMap.HashMap) = getInstance_j2_overload3 this (javaCast a1 :: HashMap.HashMap) a2
    | otherwise = getInstance_j2_overload3 this (javaCast a1 :: HashMap.HashMap) a2

getInstance_j2_overload1 :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload1 object_ a1 a2 = jmethod object_ "getInstance_overload1" (\() -> (getInstance_j2_overload1_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1 a2

getInstance_j2_overload1_super :: (JavaObjectClass this_) => this_ -> String -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload1_super object_ a1 a2 = (getInstance_j2_overload1_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1 a2

getInstance_j2_overload1_impl :: StoreThemeCategoryFactory -> String -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload1_impl this categoryPath level = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getInstance(String, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 categoryPath)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_3 (jget (this).transformInfoInterface) categoryPropertiesFactoryInterface level)) :: CategoryInterface.CategoryInterface))


-- Java overloads of getInstance: calls the overload for the types of the arguments
getInstance_j3 :: (JavaObjectClass this_, JavaObjectClass o3) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> o3 -> IO (CategoryInterface.CategoryInterface)
getInstance_j3 this a1 a2 a3
    | jisInstanceOf a3 (javaNull :: String) = getInstance_j3_overload1 this a1 a2 (javaCast a3 :: String)
    | jisInstanceOf a3 (javaNull :: Node.Node) = getInstance_j3_overload2 this a1 a2 (javaCast a3 :: Node.Node)
    | jisInstanceOf a3 (javaNull :: HashMap.HashMap) = getInstance_j3_overload3 this a1 a2 (javaCast a3 :: HashMap.HashMap)
    | otherwise = getInstance_j3_overload3 this a1 a2 (javaCast a3 :: HashMap.HashMap)

getInstance_j3_overload1 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload1 object_ a1 a2 a3 = jmethod object_ "getInstance_3_overload1" (\() -> (getInstance_j3_overload1_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1 a2 a3

getInstance_j3_overload1_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload1_super object_ a1 a2 a3 = (getInstance_j3_overload1_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1 a2 a3

getInstance_j3_overload1_impl :: StoreThemeCategoryFactory -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> String -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload1_impl this rootCategoryInterface parentCategoryInterface categoryPath = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget this.commonStrings)).eXCEPTION) this "getInstance(CategoryInterface, CategoryInterface , String, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 categoryPath)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_4 (jget (this).transformInfoInterface) rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))


getInstance_j2_overload2 :: (JavaObjectClass this_) => this_ -> Node.Node -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload2 object_ a1 a2 = jmethod object_ "getInstance_overload2" (\() -> (getInstance_j2_overload2_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1 a2

getInstance_j2_overload2_super :: (JavaObjectClass this_) => this_ -> Node.Node -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload2_super object_ a1 a2 = (getInstance_j2_overload2_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1 a2

getInstance_j2_overload2_impl :: StoreThemeCategoryFactory -> Node.Node -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload2_impl this node level = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getInstance(Node, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 node)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_3 (jget (this).transformInfoInterface) categoryPropertiesFactoryInterface level)) :: CategoryInterface.CategoryInterface))


getInstance_j3_overload2 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload2 object_ a1 a2 a3 = jmethod object_ "getInstance_3_overload2" (\() -> (getInstance_j3_overload2_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1 a2 a3

getInstance_j3_overload2_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload2_super object_ a1 a2 a3 = (getInstance_j3_overload2_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1 a2 a3

getInstance_j3_overload2_impl :: StoreThemeCategoryFactory -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload2_impl this rootCategoryInterface parentCategoryInterface node = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget this.commonStrings)).eXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, Node, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 node)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_4 (jget (this).transformInfoInterface) rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))


getInstance_j2_overload3 :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload3 object_ a1 a2 = jmethod object_ "getInstance_overload3" (\() -> (getInstance_j2_overload3_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1 a2

getInstance_j2_overload3_super :: (JavaObjectClass this_) => this_ -> HashMap.HashMap -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload3_super object_ a1 a2 = (getInstance_j2_overload3_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1 a2

getInstance_j2_overload3_impl :: StoreThemeCategoryFactory -> HashMap.HashMap -> Int -> IO (CategoryInterface.CategoryInterface)
getInstance_j2_overload3_impl this categoryPropertiesHashMap level = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "getInstance(HashMap)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 categoryPropertiesHashMap)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_3 (jget (this).transformInfoInterface) categoryPropertiesFactoryInterface level)) :: CategoryInterface.CategoryInterface))


getInstance_j3_overload3 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> HashMap.HashMap -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload3 object_ a1 a2 a3 = jmethod object_ "getInstance_3_overload3" (\() -> (getInstance_j3_overload3_impl (javaCast object_ :: StoreThemeCategoryFactory))) () a1 a2 a3

getInstance_j3_overload3_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> HashMap.HashMap -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload3_super object_ a1 a2 a3 = (getInstance_j3_overload3_impl (javaCast object_ :: StoreThemeCategoryFactory)) a1 a2 a3

getInstance_j3_overload3_impl :: StoreThemeCategoryFactory -> CategoryInterface.CategoryInterface -> CategoryInterface.CategoryInterface -> HashMap.HashMap -> IO (CategoryInterface.CategoryInterface)
getInstance_j3_overload3_impl this rootCategoryInterface parentCategoryInterface categoryPropertiesHashMap = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget this.commonStrings)).eXCEPTION) this "getInstance(CategoryInterface, CategoryInterface, HashMap)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (CategoryPropertiesFactory.new_1 categoryPropertiesHashMap)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (StoreThemeCategory.new_4 (jget (this).transformInfoInterface) rootCategoryInterface parentCategoryInterface categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))

-- The Java overloads of getInstance by their parameter count
class JArity_StoreThemeCategoryFactory_getInstance f_ where
    getInstance :: f_
instance (JavaObjectClass this_, JavaObjectClass o1, a2 ~ (Int), r_ ~ (CategoryInterface.CategoryInterface)) => JArity_StoreThemeCategoryFactory_getInstance (this_ -> o1 -> a2 -> IO r_) where
    getInstance = getInstance_j2
instance (JavaObjectClass this_, a1 ~ (CategoryInterface.CategoryInterface), a2 ~ (CategoryInterface.CategoryInterface), JavaObjectClass o3, r_ ~ (CategoryInterface.CategoryInterface)) => JArity_StoreThemeCategoryFactory_getInstance (this_ -> a1 -> a2 -> o3 -> IO r_) where
    getInstance = getInstance_j3


