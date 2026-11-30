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
-- package org.allbinary.business.category.store
module StoreCategoryFactory (module StoreCategoryFactory, module CategoryAbstractFactory) where

import CategoryAbstractFactory hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getRootInstance_j0, getRootInstance_j0_super, getRootInstance_j0_impl, getRootInstance, getRootInstance_j1, getRootInstance_j1_super, getRootInstance_j1_impl, getRootInstance, getRootInstanceFromNode, getRootInstanceFromNode_super, getRootInstanceFromNode_impl, logUtil, transformInfoInterface)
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
import qualified CommonStrings -- same package or java.lang
import qualified BasicArrayList -- same package or java.lang
import qualified Category -- org.allbinary.business.category.Category
import qualified CategoryAbstractFactory -- org.allbinary.business.category.CategoryAbstractFactory
import qualified CategoryFactoryInterface -- org.allbinary.business.category.CategoryFactoryInterface
import qualified CategoryInterface -- org.allbinary.business.category.CategoryInterface
import qualified CategoryUtil -- org.allbinary.business.category.CategoryUtil
import qualified CategoryPropertiesFactoryInterface -- org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
import qualified RootStoreCategoryPropertiesFactory -- org.allbinary.business.category.properties.root.store.RootStoreCategoryPropertiesFactory
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified Node -- org.w3c.dom.Node
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements CategoryFactoryInterface
data StoreCategoryFactory = StoreCategoryFactory
    { header_ :: JavaHeader
    , base :: CategoryAbstractFactory.CategoryAbstractFactory
    , logUtil :: IORef (LogUtil.LogUtil)
    , transformInfoInterface :: IORef (TransformInfoInterface.TransformInfoInterface)
    }

instance JavaNull StoreCategoryFactory where
    javaNull = javaNullRecord "StoreCategoryFactory"

instance JavaEquals StoreCategoryFactory where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq StoreCategoryFactory where
    (==) = jrecordEquals

instance JavaObjectClass StoreCategoryFactory where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.business.category.store.StoreCategoryFactory"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CategoryAbstractFactory.CategoryAbstractFactory) a => JavaFieldOf.JFieldOf n StoreCategoryFactory a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" StoreCategoryFactory a where
    jfieldOf object = object.logUtil

instance (a ~ (TransformInfoInterface.TransformInfoInterface)) => JavaFieldOf.JFieldOf "transformInfoInterface" StoreCategoryFactory a where
    jfieldOf object = object.transformInfoInterface

newRecord_ :: IO StoreCategoryFactory
newRecord_ = do
    base <- CategoryAbstractFactory.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    transformInfoInterface <- newIORef javaNull
    let this = StoreCategoryFactory header_ base logUtil transformInfoInterface
    jregisterLevel header_ this
    CategoryFactoryInterface.registerInterface_ header_
    jregisterMethod header_ "getRootInstance" (\() -> getRootInstance_j0_impl this)
    jregisterMethod header_ "getRootInstance_1" (\() -> getRootInstance_j1_impl this)
    jregisterMethod header_ "getRootInstanceFromNode" (\() -> getRootInstanceFromNode_impl this)
    pure this

initFields_ :: StoreCategoryFactory -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO StoreCategoryFactory
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: StoreCategoryFactory -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        CategoryAbstractFactory.init_ this.base
        initFields_ this
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).sTART) this "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        jset (this).transformInfoInterface (transformInfoInterface)
        pure ()


getRootInstance_j0 :: (JavaObjectClass this_) => this_ -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0 object_ = jmethod object_ "getRootInstance" (\() -> (getRootInstance_j0_impl (javaCast object_ :: StoreCategoryFactory))) ()

getRootInstance_j0_super :: (JavaObjectClass this_) => this_ -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0_super object_ = (getRootInstance_j0_impl (javaCast object_ :: StoreCategoryFactory))

getRootInstance_j0_impl :: StoreCategoryFactory -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j0_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).eXCEPTION) this "getInstance(String, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (RootStoreCategoryPropertiesFactory.new_1 (jget (this).transformInfoInterface))) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (Category.new_1 categoryPropertiesFactoryInterface)) :: CategoryInterface.CategoryInterface))


getRootInstance_j1 :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1 object_ a1 = jmethod object_ "getRootInstance_1" (\() -> (getRootInstance_j1_impl (javaCast object_ :: StoreCategoryFactory))) () a1

getRootInstance_j1_super :: (JavaObjectClass this_) => this_ -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1_super object_ a1 = (getRootInstance_j1_impl (javaCast object_ :: StoreCategoryFactory)) a1

getRootInstance_j1_impl :: StoreCategoryFactory -> AbPath.AbPath -> IO (CategoryInterface.CategoryInterface)
getRootInstance_j1_impl this categoryPath = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget this.base.commonStrings)).eXCEPTION) this "getInstance(String, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            level <- (CategoryUtil.getPathLevel categoryPath)
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (RootStoreCategoryPropertiesFactory.new_2 (jget (this).transformInfoInterface) categoryPath)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            javaReturn ((javaCast (jio (Category.new_2 categoryPropertiesFactoryInterface level)) :: CategoryInterface.CategoryInterface))

-- The Java overloads of getRootInstance by their parameter count
class JArity_StoreCategoryFactory_getRootInstance f_ where
    getRootInstance :: f_
instance (JavaObjectClass this_, r_ ~ (CategoryInterface.CategoryInterface)) => JArity_StoreCategoryFactory_getRootInstance (this_ -> IO r_) where
    getRootInstance = getRootInstance_j0
instance (JavaObjectClass this_, a1 ~ (AbPath.AbPath), r_ ~ (CategoryInterface.CategoryInterface)) => JArity_StoreCategoryFactory_getRootInstance (this_ -> a1 -> IO r_) where
    getRootInstance = getRootInstance_j1


getRootInstanceFromNode :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode object_ a1 = jmethod object_ "getRootInstanceFromNode" (\() -> (getRootInstanceFromNode_impl (javaCast object_ :: StoreCategoryFactory))) () a1

getRootInstanceFromNode_super :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode_super object_ a1 = (getRootInstanceFromNode_impl (javaCast object_ :: StoreCategoryFactory)) a1

getRootInstanceFromNode_impl :: StoreCategoryFactory -> Node.Node -> IO (CategoryInterface.CategoryInterface)
getRootInstanceFromNode_impl this node = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eNTITYFACTORYERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).eXCEPTION) this "getInstance(String, int)" e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryPropertiesFactoryInterface <- jpure ((javaCast (jio (RootStoreCategoryPropertiesFactory.new_2 (jget (this).transformInfoInterface) node)) :: CategoryPropertiesFactoryInterface.CategoryPropertiesFactoryInterface))
            categoryPath <- (AbPath.new_2 (jio (CategoryUtil.getNameFromNode node)) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            level <- (CategoryUtil.getPathLevel categoryPath)
            javaReturn ((javaCast (jio (Category.new_2 categoryPropertiesFactoryInterface level)) :: CategoryInterface.CategoryInterface))


