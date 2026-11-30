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
module CategoryLoader (module CategoryLoader, module CategoryModifierTree) where

import CategoryModifierTree hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getDoc, getDoc_super, getDoc_impl, get_overload1, get_overload1_super, get_overload1_impl, get, get_overload2, get_overload2_super, get_overload2_impl, get, getAll_j1_overload1, getAll_j1_overload1_super, getAll_j1_overload1_impl, getAll, getAll_j1, getAll_j1_overload2, getAll_j1_overload2_super, getAll_j1_overload2_impl, getAll, getAll_j1, getAll_j2, getAll_j2_super, getAll_j2_impl, getAll, addProperties, addProperties_super, addProperties_impl, logUtil)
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
import qualified CategoryHierarchyInterface -- same package or java.lang
import qualified CategoryPrivateTree -- same package or java.lang
import qualified CategoryData -- org.allbinary.business.category.CategoryData
import qualified CategoryFactoryInterface -- org.allbinary.business.category.CategoryFactoryInterface
import qualified CategoryInterface -- org.allbinary.business.category.CategoryInterface
import qualified CategoryProperties -- org.allbinary.business.category.properties.CategoryProperties
import qualified CategoryPropertiesInterface -- org.allbinary.business.category.properties.CategoryPropertiesInterface
import qualified DomSearchHelper -- org.allbinary.data.tree.dom.DomSearchHelper
import qualified DomDocumentHelper -- org.allbinary.data.tree.dom.document.DomDocumentHelper
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified CryptFileReader -- org.allbinary.logic.control.crypt.file.CryptFileReader
import qualified AbFile -- org.allbinary.logic.io.file.AbFile
import qualified AbPath -- org.allbinary.logic.io.path.AbPath
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified NodeList -- org.w3c.dom.NodeList
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified CategoryModifierTree
import qualified CategoryLoaderInterface

default (Int, Int64, Double)

-- implements CategoryLoaderInterface
data CategoryLoader = CategoryLoader
    { header_ :: JavaHeader
    , base :: CategoryModifierTree.CategoryModifierTree
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull CategoryLoader where
    javaNull = javaNullRecord "CategoryLoader"

instance JavaEquals CategoryLoader where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CategoryLoader where
    (==) = jrecordEquals

instance JavaObjectClass CategoryLoader where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.data.tree.category.CategoryLoader"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (CategoryModifierTree.CategoryModifierTree) a => JavaFieldOf.JFieldOf n CategoryLoader a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" CategoryLoader a where
    jfieldOf object = object.logUtil

newRecord_ :: IO CategoryLoader
newRecord_ = do
    base <- CategoryModifierTree.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = CategoryLoader header_ base logUtil
    jregisterLevel header_ this
    CategoryLoaderInterface.registerInterface_ header_
    jregisterMethod header_ "getDoc" (\() -> getDoc_impl this)
    jregisterMethod header_ "get_overload1" (\() -> get_overload1_impl this)
    jregisterMethod header_ "get_overload2" (\() -> get_overload2_impl this)
    jregisterMethod header_ "getAll_overload1" (\() -> getAll_j1_overload1_impl this)
    jregisterMethod header_ "getAll_overload2" (\() -> getAll_j1_overload2_impl this)
    jregisterMethod header_ "getAll_2" (\() -> getAll_j2_impl this)
    jregisterMethod header_ "addProperties" (\() -> addProperties_impl this)
    pure this

initFields_ :: CategoryLoader -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_1 :: CategoryFactoryInterface.CategoryFactoryInterface -> IO CategoryLoader
new_1 categoryFactoryInterface = do
    this <- newRecord_
    init_1 this categoryFactoryInterface
    pure this

init_1 :: CategoryLoader -> CategoryFactoryInterface.CategoryFactoryInterface -> IO ()
init_1 this categoryFactoryInterface = do
        CategoryModifierTree.init_1 this.base (categoryFactoryInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).cATEGORY))) $ do
            Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).sTART) this "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)")
        pure ()


getDoc :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> IO (Document.Document)
getDoc object_ a1 = jmethod object_ "getDoc" (\() -> (getDoc_impl (javaCast object_ :: CategoryLoader))) () a1

getDoc_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> IO (Document.Document)
getDoc_super object_ a1 = (getDoc_impl (javaCast object_ :: CategoryLoader)) a1

getDoc_impl :: CategoryLoader -> CategoryInterface.CategoryInterface -> IO (Document.Document)
getDoc_impl this categoryInterface = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Exception.handle (\(e2 :: JavaException) -> do
                    Control.Monad.void (LogUtil.put ((jget (this).logUtil)) "Could Not Log Category" this "getDoc" e)
                    ) $ do
                    Control.Monad.void (CategoryInterface.log categoryInterface)
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this "getDoc" e)
            javaReturn ((javaNull :: Document.Document))
            ) $ do
            if ((jio (CategoryPropertiesInterface.getPath ((jio (CategoryInterface.getProperties categoryInterface))) (jio (CategoryInterface.getHierarchy categoryInterface)))) /= javaNull) then do
                when ((jio (CategoryHierarchyInterface.getLevel ((jio (CategoryInterface.getHierarchy categoryInterface))))) == 1) $ do
                    rootAbFile <- (AbFile.createAbFileFromAbPath (jio (CategoryInterface.getRootFilePath categoryInterface)))
                    when (Prelude.not (jio (AbFile.isDirectory rootAbFile))) $ do
                        Control.Monad.void (AbFile.mkdirs rootAbFile)
                        when (Prelude.not (jio (AbFile.isDirectory rootAbFile))) $ do
                            javaThrow ((JavaException "Exception" "Could Not Create Directory"))
                        Control.Monad.void (CategoryModifierTree.save this categoryInterface)
                fileAbPath <- (CategoryInterface.getFilePath categoryInterface)
                cryptFileReader <- (CryptFileReader.new_2 (jget ((jio (CategoryData.getInstance))).uNCRYPTED_EXTENSION) (jget ((jio (CategoryData.getInstance))).eNCRYPTED_EXTENSION))
                document <- (fmap (\value_ -> javaCast value_ :: Document.Document) (DomDocumentHelper.create_j1 (jio (CryptFileReader.get cryptFileReader fileAbPath))))
                javaReturn (document)
            else do
                javaThrow ((JavaException "Exception" "Null Category"))


-- Java overloads of get: calls the overload for the types of the arguments
get :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (CategoryInterface.CategoryInterface)
get this a1
    | jisInstanceOf a1 (javaNull :: CategoryInterface.CategoryInterface) = get_overload1 this (javaCast a1 :: CategoryInterface.CategoryInterface)
    | jisInstanceOf a1 (javaNull :: Document.Document) = get_overload2 this (javaCast a1 :: Document.Document)
    | otherwise = get_overload2 this (javaCast a1 :: Document.Document)

get_overload1 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> IO (CategoryInterface.CategoryInterface)
get_overload1 object_ a1 = jmethod object_ "get_overload1" (\() -> (get_overload1_impl (javaCast object_ :: CategoryLoader))) () a1

get_overload1_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> IO (CategoryInterface.CategoryInterface)
get_overload1_super object_ a1 = (get_overload1_impl (javaCast object_ :: CategoryLoader)) a1

get_overload1_impl :: CategoryLoader -> CategoryInterface.CategoryInterface -> IO (CategoryInterface.CategoryInterface)
get_overload1_impl this categoryInterface = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this (jget ((jget (this).base.commonStrings)).gET) e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            document <- (CategoryLoader.getDoc this categoryInterface)
            categoryNode <- (DomSearchHelper.getNode (jget ((jio (CategoryData.getInstance))).nAME) (jio (Document.getChildNodes document)))
            javaReturn =<< (CategoryLoader.addProperties this categoryInterface (jio (Node.getChildNodes categoryNode)))


get_overload2 :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (CategoryInterface.CategoryInterface)
get_overload2 object_ a1 = jmethod object_ "get_overload2" (\() -> (get_overload2_impl (javaCast object_ :: CategoryLoader))) () a1

get_overload2_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (CategoryInterface.CategoryInterface)
get_overload2_super object_ a1 = (get_overload2_impl (javaCast object_ :: CategoryLoader)) a1

get_overload2_impl :: CategoryLoader -> Document.Document -> IO (CategoryInterface.CategoryInterface)
get_overload2_impl this document = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this (jget ((jget (this).base.commonStrings)).gET) e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryNode <- (DomSearchHelper.getNode (jget ((jio (CategoryData.getInstance))).nAME) (jio (Document.getChildNodes document)))
            loadedCategoryInterface <- (CategoryFactoryInterface.getRootInstanceFromNode ((jget (this).base.base.categoryFactoryInterface)) categoryNode)
            javaReturn =<< (CategoryLoader.addProperties this loadedCategoryInterface (jio (Node.getChildNodes categoryNode)))


-- Java overloads of getAll: calls the overload for the types of the arguments
getAll_j1 :: (JavaObjectClass this_, JavaObjectClass o1) => this_ -> o1 -> IO (CategoryInterface.CategoryInterface)
getAll_j1 this a1
    | jisInstanceOf a1 (javaNull :: CategoryInterface.CategoryInterface) = getAll_j1_overload1 this (javaCast a1 :: CategoryInterface.CategoryInterface)
    | jisInstanceOf a1 (javaNull :: Document.Document) = getAll_j1_overload2 this (javaCast a1 :: Document.Document)
    | otherwise = getAll_j1_overload2 this (javaCast a1 :: Document.Document)

getAll_j1_overload1 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> IO (CategoryInterface.CategoryInterface)
getAll_j1_overload1 object_ a1 = jmethod object_ "getAll_overload1" (\() -> (getAll_j1_overload1_impl (javaCast object_ :: CategoryLoader))) () a1

getAll_j1_overload1_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> IO (CategoryInterface.CategoryInterface)
getAll_j1_overload1_super object_ a1 = (getAll_j1_overload1_impl (javaCast object_ :: CategoryLoader)) a1

getAll_j1_overload1_impl :: CategoryLoader -> CategoryInterface.CategoryInterface -> IO (CategoryInterface.CategoryInterface)
getAll_j1_overload1_impl this categoryInterface = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this (jget ((jget (this).base.commonStrings)).gET) e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            document <- (CategoryLoader.getDoc this categoryInterface)
            javaReturn =<< (CategoryLoader.getAll_j1 this document)


getAll_j1_overload2 :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (CategoryInterface.CategoryInterface)
getAll_j1_overload2 object_ a1 = jmethod object_ "getAll_overload2" (\() -> (getAll_j1_overload2_impl (javaCast object_ :: CategoryLoader))) () a1

getAll_j1_overload2_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (CategoryInterface.CategoryInterface)
getAll_j1_overload2_super object_ a1 = (getAll_j1_overload2_impl (javaCast object_ :: CategoryLoader)) a1

getAll_j1_overload2_impl :: CategoryLoader -> Document.Document -> IO (CategoryInterface.CategoryInterface)
getAll_j1_overload2_impl this document = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this (jget ((jget (this).base.commonStrings)).gET) e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            categoryNode <- (DomSearchHelper.getNode (jget ((jio (CategoryData.getInstance))).nAME) (jio (Document.getChildNodes document)))
            loadedCategoryInterface <- (CategoryFactoryInterface.getRootInstanceFromNode ((jget (this).base.base.categoryFactoryInterface)) categoryNode)
            javaReturn =<< (CategoryLoader.addProperties this loadedCategoryInterface (jio (Node.getChildNodes categoryNode)))


getAll_j2 :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> NodeList.NodeList -> IO (CategoryInterface.CategoryInterface)
getAll_j2 object_ a1 a2 = jmethod object_ "getAll_2" (\() -> (getAll_j2_impl (javaCast object_ :: CategoryLoader))) () a1 a2

getAll_j2_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> NodeList.NodeList -> IO (CategoryInterface.CategoryInterface)
getAll_j2_super object_ a1 a2 = (getAll_j2_impl (javaCast object_ :: CategoryLoader)) a1 a2

getAll_j2_impl :: CategoryLoader -> CategoryInterface.CategoryInterface -> NodeList.NodeList -> IO (CategoryInterface.CategoryInterface)
getAll_j2_impl this parentCategoryInterface categoryNodeList = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this (jget ((jget (this).base.commonStrings)).gET) e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            when (categoryNodeList /= javaNull) $ do
                forM_ [0 .. (jio (NodeList.getLength categoryNodeList)) - 1] $ \index -> javaIteration (pure ()) $ do
                    categoryNode <- (NodeList.item categoryNodeList index)
                    when ((categoryNode /= javaNull) && ((jio (Node.compareTo ((jio (Node.getNodeName categoryNode))) (jget ((jio (CategoryData.getInstance))).nAME))) == 0)) $ do
                        categoryInterface <- jpure ((javaCast (jio (CategoryFactoryInterface.getInstance ((jget (this).base.base.categoryFactoryInterface)) (jio (CategoryHierarchyInterface.getRoot ((jio (CategoryInterface.getHierarchy parentCategoryInterface))))) parentCategoryInterface categoryNode)) :: CategoryInterface.CategoryInterface))
                        Control.Monad.void (CategoryInterface.addChild parentCategoryInterface categoryInterface)
            javaReturn (parentCategoryInterface)

-- The Java overloads of getAll by their parameter count
class JArity_CategoryLoader_getAll f_ where
    getAll :: f_
instance (JavaObjectClass this_, JavaObjectClass o1, r_ ~ (CategoryInterface.CategoryInterface)) => JArity_CategoryLoader_getAll (this_ -> o1 -> IO r_) where
    getAll = getAll_j1
instance (JavaObjectClass this_, a1 ~ (CategoryInterface.CategoryInterface), a2 ~ (NodeList.NodeList), r_ ~ (CategoryInterface.CategoryInterface)) => JArity_CategoryLoader_getAll (this_ -> a1 -> a2 -> IO r_) where
    getAll = getAll_j2


addProperties :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> NodeList.NodeList -> IO (CategoryInterface.CategoryInterface)
addProperties object_ a1 a2 = jmethod object_ "addProperties" (\() -> (addProperties_impl (javaCast object_ :: CategoryLoader))) () a1 a2

addProperties_super :: (JavaObjectClass this_) => this_ -> CategoryInterface.CategoryInterface -> NodeList.NodeList -> IO (CategoryInterface.CategoryInterface)
addProperties_super object_ a1 a2 = (addProperties_impl (javaCast object_ :: CategoryLoader)) a1 a2

addProperties_impl :: CategoryLoader -> CategoryInterface.CategoryInterface -> NodeList.NodeList -> IO (CategoryInterface.CategoryInterface)
addProperties_impl this loadedCategoryInterface categoryNodeList = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).base.commonStrings)).fAILURE) this (jget ((jget (this).base.commonStrings)).gET) e)
            javaReturn ((javaNull :: CategoryInterface.CategoryInterface))
            ) $ do
            when (categoryNodeList /= javaNull) $ do
                forM_ [0 .. (jio (NodeList.getLength categoryNodeList)) - 1] $ \index -> javaIteration (pure ()) $ do
                    categoryNode <- (NodeList.item categoryNodeList index)
                    when ((categoryNode /= javaNull) && ((jio (Node.compareTo ((jio (Node.getNodeName categoryNode))) (jget ((jio (CategoryData.getInstance))).nAME))) == 0)) $ do
                        categoryPropertiesInterface <- jpure ((javaCast (jio (CategoryProperties.new_1 categoryNode)) :: CategoryPropertiesInterface.CategoryPropertiesInterface))
                        Control.Monad.void (CategoryInterface.addChildProperty loadedCategoryInterface categoryPropertiesInterface)
            javaReturn (loadedCategoryInterface)


