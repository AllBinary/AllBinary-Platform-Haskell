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
-- package admin.taghelpers
module CategoryRequestHelper (module CategoryRequestHelper, module ModifyTable) where

import ModifyTable hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getXmlData, getXmlData_super, getXmlData_impl, setCategoryLoader, setCategoryLoader_super, setCategoryLoader_impl, insert, insert_super, insert_impl, delete, delete_super, delete_impl, viewCategory, viewCategory_super, viewCategory_impl, viewCategories, viewCategories_super, viewCategories_impl, update, update_super, update_impl, logUtil, pageContext, hashMap, request, categoryLoaderInterface, categoryInterface, childCategoryInterface, transformInfoInterface, categoryRequest)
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
import qualified BasicArrayList -- same package or java.lang
import qualified CommonStrings -- same package or java.lang
import qualified CategoryView -- same package or java.lang
import qualified CategoryAbstractFactory -- same package or java.lang
import qualified AbContext -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified Map -- java.util.Map
import qualified Set -- java.util.Set
import qualified HttpServletRequest -- javax.servlet.http.HttpServletRequest
import qualified PageContext -- javax.servlet.jsp.PageContext
import qualified CategoryComponent -- org.allbinary.business.category.CategoryComponent
import qualified CategoryData -- org.allbinary.business.category.CategoryData
import qualified CategoryInterface -- org.allbinary.business.category.CategoryInterface
import qualified StoreCategoryFactory -- org.allbinary.business.category.store.StoreCategoryFactory
import qualified StoreFrontData -- org.allbinary.business.context.modules.storefront.StoreFrontData
import qualified StoreFrontFactory -- org.allbinary.business.context.modules.storefront.StoreFrontFactory
import qualified StoreFrontInterface -- org.allbinary.business.context.modules.storefront.StoreFrontInterface
import qualified CategoryLoaderFactory -- org.allbinary.data.tree.category.CategoryLoaderFactory
import qualified CategoryLoaderInterface -- org.allbinary.data.tree.category.CategoryLoaderInterface
import qualified DomNodeHelper -- org.allbinary.data.tree.dom.DomNodeHelper
import qualified DomSearchHelper -- org.allbinary.data.tree.dom.DomSearchHelper
import qualified DomDocumentHelper -- org.allbinary.data.tree.dom.document.DomDocumentHelper
import qualified XmlDocumentHelper -- org.allbinary.data.tree.dom.document.XmlDocumentHelper
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified TransformInfoBasic -- org.allbinary.logic.visual.transform.info.TransformInfoBasic
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified ModifyTable

default (Int, Int64, Double)

data CategoryRequestHelper = CategoryRequestHelper
    { header_ :: JavaHeader
    , base :: ModifyTable.ModifyTable
    , logUtil :: IORef (LogUtil.LogUtil)
    , pageContext :: IORef (PageContext.PageContext)
    , hashMap :: IORef (HashMap.HashMap)
    , request :: IORef (HttpServletRequest.HttpServletRequest)
    , categoryLoaderInterface :: IORef (CategoryLoaderInterface.CategoryLoaderInterface)
    , categoryInterface :: IORef (CategoryInterface.CategoryInterface)
    , childCategoryInterface :: IORef (CategoryInterface.CategoryInterface)
    , transformInfoInterface :: IORef (TransformInfoInterface.TransformInfoInterface)
    }

instance JavaNull CategoryRequestHelper where
    javaNull = javaNullRecord "CategoryRequestHelper"

instance JavaEquals CategoryRequestHelper where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CategoryRequestHelper where
    (==) = jrecordEquals

instance JavaObjectClass CategoryRequestHelper where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "admin.taghelpers.CategoryRequestHelper"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (ModifyTable.ModifyTable) a => JavaFieldOf.JFieldOf n CategoryRequestHelper a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" CategoryRequestHelper a where
    jfieldOf object = object.logUtil

instance (a ~ (PageContext.PageContext)) => JavaFieldOf.JFieldOf "pageContext" CategoryRequestHelper a where
    jfieldOf object = object.pageContext

instance (a ~ (HashMap.HashMap)) => JavaFieldOf.JFieldOf "hashMap" CategoryRequestHelper a where
    jfieldOf object = object.hashMap

instance (a ~ (HttpServletRequest.HttpServletRequest)) => JavaFieldOf.JFieldOf "request" CategoryRequestHelper a where
    jfieldOf object = object.request

instance (a ~ (CategoryLoaderInterface.CategoryLoaderInterface)) => JavaFieldOf.JFieldOf "categoryLoaderInterface" CategoryRequestHelper a where
    jfieldOf object = object.categoryLoaderInterface

instance (a ~ (CategoryInterface.CategoryInterface)) => JavaFieldOf.JFieldOf "categoryInterface" CategoryRequestHelper a where
    jfieldOf object = object.categoryInterface

instance (a ~ (CategoryInterface.CategoryInterface)) => JavaFieldOf.JFieldOf "childCategoryInterface" CategoryRequestHelper a where
    jfieldOf object = object.childCategoryInterface

instance (a ~ (TransformInfoInterface.TransformInfoInterface)) => JavaFieldOf.JFieldOf "transformInfoInterface" CategoryRequestHelper a where
    jfieldOf object = object.transformInfoInterface

categoryRequest :: String
{-# NOINLINE categoryRequest #-}
categoryRequest = unsafePerformIO ((StringMaker.toString ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.append ((jio (StringMaker.new_))) "<"))) (jget ((jio (CategoryData.getInstance))).rEQUEST)))) ">")))))

newRecord_ :: IO CategoryRequestHelper
newRecord_ = do
    base <- ModifyTable.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    pageContext <- newIORef javaNull
    hashMap <- newIORef javaNull
    request <- newIORef javaNull
    categoryLoaderInterface <- newIORef javaNull
    categoryInterface <- newIORef javaNull
    childCategoryInterface <- newIORef javaNull
    transformInfoInterface <- newIORef javaNull
    let this = CategoryRequestHelper header_ base logUtil pageContext hashMap request categoryLoaderInterface categoryInterface childCategoryInterface transformInfoInterface
    jregisterLevel header_ this
    jregisterMethod header_ "getXmlData" (\() -> getXmlData_impl this)
    jregisterMethod header_ "setCategoryLoader" (\() -> setCategoryLoader_impl this)
    jregisterMethod header_ "insert" (\() -> insert_impl this)
    jregisterMethod header_ "delete" (\() -> delete_impl this)
    jregisterMethod header_ "viewCategory" (\() -> viewCategory_impl this)
    jregisterMethod header_ "viewCategories" (\() -> viewCategories_impl this)
    jregisterMethod header_ "update" (\() -> update_impl this)
    pure this

initFields_ :: CategoryRequestHelper -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_2 :: HashMap.HashMap -> PageContext.PageContext -> IO CategoryRequestHelper
new_2 hashMap pageContext = do
    this <- newRecord_
    init_2 this hashMap pageContext
    pure this

init_2 :: CategoryRequestHelper -> HashMap.HashMap -> PageContext.PageContext -> IO ()
init_2 this hashMap pageContext = do
        ModifyTable.init_ this.base
        initFields_ this
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "CategoryRequestHelper()" e)
            ) $ do
            jset (this).request ((javaCast (jio (PageContext.getRequest pageContext)) :: HttpServletRequest.HttpServletRequest))
            jset (this).pageContext (pageContext)
            jset (this).hashMap (hashMap)
            Control.Monad.void (CategoryRequestHelper.getXmlData this)
        pure ()


getXmlData :: (JavaObjectClass this_) => this_ -> IO (())
getXmlData object_ = jmethod object_ "getXmlData" (\() -> (getXmlData_impl (javaCast object_ :: CategoryRequestHelper))) ()

getXmlData_super :: (JavaObjectClass this_) => this_ -> IO (())
getXmlData_super object_ = (getXmlData_impl (javaCast object_ :: CategoryRequestHelper))

getXmlData_impl :: CategoryRequestHelper -> IO (())
getXmlData_impl this = do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" this))).eXCEPTION) this "getXmlData()" e)
            ) $ do
            map <- (HttpServletRequest.getParameterMap ((jget (this).request)))
            categoryData <- (CategoryData.getInstance)
            keys <- (Map.keySet map)
            keyArray <- (Set.toArray keys)
            size <- jpure ((jlength keyArray))
            when (size > 0) $ do
                xmlRequest <- newIORef =<< jpure ((javaCast (jindex keyArray (0)) :: String))
                index <- jpure (1)
                Control.Exception.handle (\JavaBreak -> pure ()) $ fix $ \loop -> pure () >>= \() -> when ((index < size) && (Prelude.not (Data.List.isPrefixOf (CategoryRequestHelper.categoryRequest) (jget xmlRequest)))) $ javaIteration (loop) $ do
                    jset xmlRequest ((javaCast (jindex keyArray (index)) :: String))
                    when (Data.List.isPrefixOf (CategoryRequestHelper.categoryRequest) (jget xmlRequest)) $ do
                        throwIO JavaBreak
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPER))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jget xmlRequest) this "getXmlData()")
                document <- (fmap (\value_ -> javaCast value_ :: Document.Document) (DomDocumentHelper.create_j1 (jget xmlRequest)))
                requestNode <- (DomSearchHelper.getNode (jget (categoryData).rEQUEST) (jio (Document.getChildNodes document)))
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPER))) $ do
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) (jio (XmlDocumentHelper.toString document)) this "getXmlData()")
                Control.Monad.void (CategoryRequestHelper.setCategoryLoader this requestNode)
                parentCategoryNode <- (DomSearchHelper.getNode (jget (categoryData).pARENT) (jio (Node.getChildNodes requestNode)))
                categoryNode <- (DomSearchHelper.getNode (jget (categoryData).nAME) (jio (Node.getChildNodes parentCategoryNode)))
                jset (this).categoryInterface ((javaCast (jio (StoreCategoryFactory.getRootInstanceFromNode ((jio (StoreCategoryFactory.new_1 (jget (this).transformInfoInterface)))) categoryNode)) :: CategoryInterface.CategoryInterface))
                assignedValue <- (CategoryLoaderInterface.get ((jget (this).categoryLoaderInterface)) (jget (this).categoryInterface))
                jset (this).categoryInterface (assignedValue)
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPER))) $ do
                    Control.Monad.void (CategoryInterface.log ((jget (this).categoryInterface)))
                    Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Loaded Parent Category" this "getXmlData()")
                childCategoryNode <- (DomSearchHelper.getNodeNoThrow (jget (categoryData).nAME) (jio (Node.getChildNodes requestNode)))
                if (childCategoryNode /= javaNull) then do
                    when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPER))) $ do
                        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Loading Child Category" this "getXmlData()")
                    jset (this).childCategoryInterface ((javaCast (jio (StoreCategoryFactory.getInstance_j1 ((jio (StoreCategoryFactory.new_1 (jget (this).transformInfoInterface)))) childCategoryNode)) :: CategoryInterface.CategoryInterface))
                    when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPER))) $ do
                        Control.Monad.void (CategoryInterface.log ((jget (this).childCategoryInterface)))
                        Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Loaded Child Category" this "getXmlData()")
                else do
                    jset (this).childCategoryInterface ((jget (this).categoryInterface))
        pure ()


-- throws Exception
setCategoryLoader :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (())
setCategoryLoader object_ a1 = jmethod object_ "setCategoryLoader" (\() -> (setCategoryLoader_impl (javaCast object_ :: CategoryRequestHelper))) () a1

setCategoryLoader_super :: (JavaObjectClass this_) => this_ -> Node.Node -> IO (())
setCategoryLoader_super object_ a1 = (setCategoryLoader_impl (javaCast object_ :: CategoryRequestHelper)) a1

setCategoryLoader_impl :: CategoryRequestHelper -> Node.Node -> IO (())
setCategoryLoader_impl this requestNode = do
        storeNameNode <- (DomSearchHelper.getNode (jget ((jio (StoreFrontData.getInstance))).nAME) (jio (Node.getChildNodes requestNode)))
        when (storeNameNode /= javaNull) $ do
            storeName <- (DomNodeHelper.getTextNodeValue_j1 storeNameNode)
            if (storeName /= javaNull) then do
                storeFrontInterface <- (fmap (\value_ -> javaCast value_ :: StoreFrontInterface.StoreFrontInterface) (StoreFrontFactory.getInstance storeName))
                jset (this).transformInfoInterface ((javaCast (jio (TransformInfoBasic.new_3 storeFrontInterface (jget (this).hashMap) (jget (this).pageContext))) :: TransformInfoInterface.TransformInfoInterface))
                when ((jget (this).transformInfoInterface) == javaNull) $ do
                    javaThrow ((JavaException "Exception" "TransformInfo null"))
                storeCategoryFactory <- (StoreCategoryFactory.new_1 (jget (this).transformInfoInterface))
                assignedValue <- (CategoryLoaderFactory.getInstance (javaCast storeCategoryFactory))
                jset (this).categoryLoaderInterface (assignedValue)
            else do
                javaThrow ((JavaException "Exception" ("Store Name Error: " ++ storeName)))
        pure ()


insert :: (JavaObjectClass this_) => this_ -> IO (String)
insert object_ = jmethod object_ "insert" (\() -> (insert_impl (javaCast object_ :: CategoryRequestHelper))) ()

insert_super :: (JavaObjectClass this_) => this_ -> IO (String)
insert_super object_ = (insert_impl (javaCast object_ :: CategoryRequestHelper))

insert_impl :: CategoryRequestHelper -> IO (String)
insert_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to add item to Category")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "insert()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("Successfully Added the following to the Category table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "inserting" this "insert()")
            Control.Monad.void (CategoryLoaderInterface.insert ((jget (this).categoryLoaderInterface)) (jget (this).categoryInterface) (jget (this).childCategoryInterface))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "insert()")
            javaReturn (success)


delete :: (JavaObjectClass this_) => this_ -> IO (String)
delete object_ = jmethod object_ "delete" (\() -> (delete_impl (javaCast object_ :: CategoryRequestHelper))) ()

delete_super :: (JavaObjectClass this_) => this_ -> IO (String)
delete_super object_ = (delete_impl (javaCast object_ :: CategoryRequestHelper))

delete_impl :: CategoryRequestHelper -> IO (String)
delete_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Exception.handle (\(e2 :: JavaException) -> do
                error <- jpure ("Failed to remove category and show the path of the failed category")
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                    Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "delete()" e2)
                javaReturn (error)
                ) $ do
                error <- jpure (("Failed to remove category: " ++ jconcatObject AbPath.toString (jio (CategoryInterface.getPath ((jget (this).childCategoryInterface))))))
                when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                    Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "delete()" e)
                javaReturn (error)
            ) $ do
            success <- jpure (((("Successfully Removed " ++ (jget ((jio (CategoryData.getInstance))).nAME)) ++ "=") ++ jconcatObject AbPath.toString (jio (CategoryInterface.getPath ((jget (this).childCategoryInterface))))))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) "Deleting" this "delete()")
            Control.Monad.void (CategoryLoaderInterface.delete ((jget (this).categoryLoaderInterface)) (jget (this).categoryInterface) (jget (this).childCategoryInterface))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "delete()")
            javaReturn (success)


viewCategory :: (JavaObjectClass this_) => this_ -> IO (String)
viewCategory object_ = jmethod object_ "viewCategory" (\() -> (viewCategory_impl (javaCast object_ :: CategoryRequestHelper))) ()

viewCategory_super :: (JavaObjectClass this_) => this_ -> IO (String)
viewCategory_super object_ = (viewCategory_impl (javaCast object_ :: CategoryRequestHelper))

viewCategory_impl :: CategoryRequestHelper -> IO (String)
viewCategory_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to get Category")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "viewCategory()" e)
            javaReturn (error)
            ) $ do
            document <- (CategoryComponent.toXmlDoc ((jio (CategoryComponent.new_1 (jget (this).childCategoryInterface)))))
            xmlString <- (XmlDocumentHelper.toString document)
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) xmlString this "viewCategory()")
            javaReturn (xmlString)


viewCategories :: (JavaObjectClass this_) => this_ -> IO (String)
viewCategories object_ = jmethod object_ "viewCategories" (\() -> (viewCategories_impl (javaCast object_ :: CategoryRequestHelper))) ()

viewCategories_super :: (JavaObjectClass this_) => this_ -> IO (String)
viewCategories_super object_ = (viewCategories_impl (javaCast object_ :: CategoryRequestHelper))

viewCategories_impl :: CategoryRequestHelper -> IO (String)
viewCategories_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to view Categories table")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "viewCategories()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ((jget ((jio (StringUtil.getInstance))).eMPTY_STRING))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "viewCategories()")
            javaReturn (success)


update :: (JavaObjectClass this_) => this_ -> IO (String)
update object_ = jmethod object_ "update" (\() -> (update_impl (javaCast object_ :: CategoryRequestHelper))) ()

update_super :: (JavaObjectClass this_) => this_ -> IO (String)
update_super object_ = (update_impl (javaCast object_ :: CategoryRequestHelper))

update_impl :: CategoryRequestHelper -> IO (String)
update_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            error <- jpure ("Failed to add Item")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGSERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).eXCEPTION) this "update()" e)
            javaReturn (error)
            ) $ do
            success <- jpure ("New Item Successfully added")
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).sQLTAGS))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) success this "update()")
            javaReturn (success)


