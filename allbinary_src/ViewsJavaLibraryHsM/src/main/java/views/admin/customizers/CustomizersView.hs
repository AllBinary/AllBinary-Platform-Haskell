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
-- package views.admin.customizers
module CustomizersView (module CustomizersView, module HttpStoreComponentView) where

import HttpStoreComponentView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, toXmlNode, toXmlNode_super, toXmlNode_impl, addDomNodeInterfaces, addDomNodeInterfaces_super, addDomNodeInterfaces_impl, view, view_super, view_impl, logUtil, commonStrings, customizersVector)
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
import qualified TransformInfoEntity -- same package or java.lang
import qualified WeblisketSession -- same package or java.lang
import qualified AbSqlBasic -- same package or java.lang
import qualified Arrays -- java.util.Arrays
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified TransformInfoEntityBuilder -- org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
import qualified DomNodeInterface -- org.allbinary.data.tree.dom.DomNodeInterface
import qualified ModDomHelper -- org.allbinary.data.tree.dom.ModDomHelper
import qualified GLOBALS2 -- org.allbinary.globals.GLOBALS2
import qualified StdUtil -- org.allbinary.logic.StdUtil
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified StringComparator -- org.allbinary.logic.control.sort.StringComparator
import qualified CustomizerTransformInfoData -- org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified TransformTemplateCustomizerData -- org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizerData
import qualified TransformTemplateCustomizersData -- org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizersData
import qualified BodyData -- org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData
import qualified TitleData -- org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
import qualified TransformTemplateCustomizerUtil -- org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil
import qualified CommonStrings -- org.allbinary.string.CommonStrings
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified HttpStoreComponentView -- views.business.context.modules.storefront.HttpStoreComponentView
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes

default (Int, Int64, Double)

-- implements DomNodeInterface
data CustomizersView = CustomizersView
    { header_ :: JavaHeader
    , base :: HttpStoreComponentView.HttpStoreComponentView
    , logUtil :: IORef (LogUtil.LogUtil)
    , commonStrings :: IORef (CommonStrings.CommonStrings)
    , customizersVector :: IORef (BasicArrayList.BasicArrayList)
    }

instance JavaNull CustomizersView where
    javaNull = javaNullRecord "CustomizersView"

instance JavaEquals CustomizersView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq CustomizersView where
    (==) = jrecordEquals

instance JavaObjectClass CustomizersView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.customizers.CustomizersView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (HttpStoreComponentView.HttpStoreComponentView) a => JavaFieldOf.JFieldOf n CustomizersView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" CustomizersView a where
    jfieldOf object = object.logUtil

instance (a ~ (CommonStrings.CommonStrings)) => JavaFieldOf.JFieldOf "commonStrings" CustomizersView a where
    jfieldOf object = object.commonStrings

instance (a ~ (BasicArrayList.BasicArrayList)) => JavaFieldOf.JFieldOf "customizersVector" CustomizersView a where
    jfieldOf object = object.customizersVector

newRecord_ :: IO CustomizersView
newRecord_ = do
    base <- HttpStoreComponentView.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    commonStrings <- newIORef javaNull
    customizersVector <- newIORef javaNull
    let this = CustomizersView header_ base logUtil commonStrings customizersVector
    jregisterLevel header_ this
    DomNodeInterface.registerInterface_ header_
    jregisterMethod header_ "toXmlNode" (\() -> toXmlNode_impl this)
    jregisterMethod header_ "addDomNodeInterfaces" (\() -> addDomNodeInterfaces_impl this)
    jregisterMethod header_ "view" (\() -> view_impl this)
    pure this

initFields_ :: CustomizersView -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    jset this.commonStrings =<< (CommonStrings.getInstance)
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO CustomizersView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: CustomizersView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        HttpStoreComponentView.init_1 this.base (transformInfoInterface)
        initFields_ this
        pure () -- super(...) is in the record above
        assignedValue <- (TransformInfoEntity.getNames ((jio (TransformInfoEntityBuilder.getInstance))) (jio (WeblisketSession.getStoreName ((jio (HttpStoreComponentView.getWeblisketSession this))))))
        jset (this).customizersVector (assignedValue)
        pure ()


toXmlNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode object_ a1 = jmethod object_ "toXmlNode" (\() -> (toXmlNode_impl (javaCast object_ :: CustomizersView))) () a1

toXmlNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toXmlNode_super object_ a1 = (toXmlNode_impl (javaCast object_ :: CustomizersView)) a1

toXmlNode_impl :: CustomizersView -> Document.Document -> IO (Node.Node)
toXmlNode_impl this document = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).xSLLOGGINGERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).fAILURE) this "toXmlNode" e)
            javaReturn ((javaNull :: Node.Node))
            ) $ do
            node <- (Document.createElement document (jget TransformTemplateCustomizersData.nAME))
            unsortedCustomizerViewVector <- (fmap (\value_ -> javaCast value_ :: BasicArrayList.BasicArrayList) (BasicArrayListD.new_))
            size <- (BasicArrayList.size ((jget (this).customizersVector)))
            forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
                viewName <- jpure ((javaCast (jio (BasicArrayList.get ((jget (this).customizersVector)) index)) :: String))
                when (((((jstringIndexOf viewName (CustomizerTransformInfoData.nAME) 0) > 0) && ((jstringIndexOf viewName (GLOBALS2.eDIT) 0) > 0)) && ((jstringIndexOf viewName (jget ((jio (BodyData.getInstance))).vIEWNAMEKEY) 0) > 0)) && ((jstringIndexOf viewName (jget ((jio (TitleData.getInstance))).vIEWNAMEKEY) 0) > 0)) $ do
                    Control.Monad.void (BasicArrayList.add unsortedCustomizerViewVector viewName)
            objectArray <- jpure ((javaCast (jio (BasicArrayList.toArray unsortedCustomizerViewVector)) :: JavaArray (Any.Any)))
            Control.Monad.void (Arrays.sort objectArray (jio (StringComparator.new_)))
            forM_ [0 .. (jlength objectArray) - 1] $ \index -> javaIteration (pure ()) $ do
                viewName <- jpure ((javaCast (jindex objectArray (index)) :: String))
                viewNameNode <- (fmap (\value_ -> javaCast value_ :: Node.Node) (ModDomHelper.createNameValueNodes_j4 document (jget TransformTemplateCustomizerData.nAME) viewName (jio (TransformTemplateCustomizerUtil.getPageNameHack ((jio (TransformTemplateCustomizerUtil.getInstance))) viewName (jio (WeblisketSession.getStoreName ((jio (HttpStoreComponentView.getWeblisketSession this)))))))))
                Control.Monad.void (Node.appendChild node viewNameNode)
            javaReturn (node)


addDomNodeInterfaces :: (JavaObjectClass this_) => this_ -> IO (())
addDomNodeInterfaces object_ = jmethod object_ "addDomNodeInterfaces" (\() -> (addDomNodeInterfaces_impl (javaCast object_ :: CustomizersView))) ()

addDomNodeInterfaces_super :: (JavaObjectClass this_) => this_ -> IO (())
addDomNodeInterfaces_super object_ = (addDomNodeInterfaces_impl (javaCast object_ :: CustomizersView))

addDomNodeInterfaces_impl :: CustomizersView -> IO (())
addDomNodeInterfaces_impl this = do
        Control.Monad.void (HttpStoreComponentView.addDomNodeInterface this (javaCast this :: DomNodeInterface.DomNodeInterface))
        pure ()


-- throws Exception
view :: (JavaObjectClass this_) => this_ -> IO (String)
view object_ = jmethod object_ "view" (\() -> (view_impl (javaCast object_ :: CustomizersView))) ()

view_super :: (JavaObjectClass this_) => this_ -> IO (String)
view_super object_ = (view_impl (javaCast object_ :: CustomizersView))

view_impl :: CustomizersView -> IO (String)
view_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).tAGHELPERERROR))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) (jget ((jget (this).commonStrings)).eXCEPTION) this "view()" e)
            javaThrow (e)
            ) $ do
            Control.Monad.void (CustomizersView.addDomNodeInterfaces this)
            javaReturn =<< (HttpStoreComponentView.view_super this.base)


