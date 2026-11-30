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
-- package views.admin.inventory.download
module EditValidationView (module EditValidationView, module DownloadableInventoryItemView) where

import DownloadableInventoryItemView hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getFormData, getFormData_super, getFormData_impl, isValid, isValid_super, isValid_impl, toValidationInfoDoc, toValidationInfoDoc_super, toValidationInfoDoc_impl, toValidationInfoNode, toValidationInfoNode_super, toValidationInfoNode_impl, validationInfo, validationInfo_super, validationInfo_impl, getTransformInfoInterface, getTransformInfoInterface_super, getTransformInfoInterface_impl, downloadItemId)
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
import qualified ItemInterface -- same package or java.lang
import qualified InventoryEntity -- same package or java.lang
import qualified HttpServletRequest -- same package or java.lang
import qualified HashMap -- java.util.HashMap
import qualified BasicArrayList -- org.allbinary.util.BasicArrayList
import qualified BasicArrayListD -- org.allbinary.util.BasicArrayListD
import qualified BasicItemData -- org.allbinary.business.user.commerce.inventory.item.BasicItemData
import qualified DownloadItemData -- org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData
import qualified DownloadableItem -- org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
import qualified MoneyException -- org.allbinary.business.user.commerce.money.MoneyException
import qualified InventoryEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityFactory
import qualified DownloadItemsEntity -- org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntity
import qualified DownloadItemsEntityFactory -- org.allbinary.data.tables.user.commerce.inventory.item.downloads.DownloadItemsEntityFactory
import qualified RequestParams -- org.allbinary.logic.communication.http.request.RequestParams
import qualified ValidationComponentInterface -- org.allbinary.logic.control.validate.ValidationComponentInterface
import qualified StringMaker -- org.allbinary.logic.string.StringMaker
import qualified StringUtil -- org.allbinary.logic.string.StringUtil
import qualified StringValidationUtil -- org.allbinary.logic.string.StringValidationUtil
import qualified TransformInfoInterface -- org.allbinary.logic.visual.transform.info.TransformInfoInterface
import qualified Document -- org.w3c.dom.Document
import qualified Node -- org.w3c.dom.Node
import qualified DownloadableInventoryItemView

default (Int, Int64, Double)

-- implements ValidationComponentInterface
data EditValidationView = EditValidationView
    { header_ :: JavaHeader
    , base :: DownloadableInventoryItemView.DownloadableInventoryItemView
    , downloadItemId :: IORef (String)
    }

instance JavaNull EditValidationView where
    javaNull = javaNullRecord "EditValidationView"

instance JavaEquals EditValidationView where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq EditValidationView where
    (==) = jrecordEquals

instance JavaObjectClass EditValidationView where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "views.admin.inventory.download.EditValidationView"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (DownloadableInventoryItemView.DownloadableInventoryItemView) a => JavaFieldOf.JFieldOf n EditValidationView a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "downloadItemId" EditValidationView a where
    jfieldOf object = object.downloadItemId

newRecord_ :: IO EditValidationView
newRecord_ = do
    base <- DownloadableInventoryItemView.newRecord_
    let header_ = base.header_
    downloadItemId <- newIORef ""
    let this = EditValidationView header_ base downloadItemId
    jregisterLevel header_ this
    ValidationComponentInterface.registerInterface_ header_
    jregisterMethod header_ "getFormData" (\() -> getFormData_impl this)
    jregisterMethod header_ "isValid" (\() -> isValid_impl this)
    jregisterMethod header_ "toValidationInfoDoc" (\() -> toValidationInfoDoc_impl this)
    jregisterMethod header_ "toValidationInfoNode" (\() -> toValidationInfoNode_impl this)
    jregisterMethod header_ "validationInfo" (\() -> validationInfo_impl this)
    jregisterMethod header_ "getTransformInfoInterface" (\() -> getTransformInfoInterface_impl this)
    pure this

initFields_ :: EditValidationView -> IO ()
initFields_ this = do
    pure ()

new_1 :: TransformInfoInterface.TransformInfoInterface -> IO EditValidationView
new_1 transformInfoInterface = do
    this <- newRecord_
    init_1 this transformInfoInterface
    pure this

init_1 :: EditValidationView -> TransformInfoInterface.TransformInfoInterface -> IO ()
init_1 this transformInfoInterface = do
        DownloadableInventoryItemView.init_2 this.base (transformInfoInterface) (jget ((jio (StringUtil.getInstance))).eMPTY_STRING)
        initFields_ this
        pure () -- super(...) is in the record above
        Control.Monad.void (EditValidationView.getFormData this)
        pure ()


-- throws Exception
getFormData :: (JavaObjectClass this_) => this_ -> IO (())
getFormData object_ = jmethod object_ "getFormData" (\() -> (getFormData_impl (javaCast object_ :: EditValidationView))) ()

getFormData_super :: (JavaObjectClass this_) => this_ -> IO (())
getFormData_super object_ = (getFormData_impl (javaCast object_ :: EditValidationView))

getFormData_impl :: EditValidationView -> IO (())
getFormData_impl this = do
        hashMap <- (RequestParams.toHashMap ((jio (RequestParams.new_1 (jget this.base.request)))))
        when (hashMap == javaNull) $ do
            javaThrow ((JavaException "Exception" "No Request Params Found"))
        jset (this).base.id ((javaCast (jio (HashMap.get hashMap (jget ((jget this.base.basicItemData)).iD))) :: String))
        jset (this).downloadItemId ((javaCast (jio (HashMap.get hashMap (DownloadItemData.iD))) :: String))
        pure ()


-- throws Exception
isValid :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid object_ = jmethod object_ "isValid" (\() -> (isValid_impl (javaCast object_ :: EditValidationView))) ()

isValid_super :: (JavaObjectClass this_) => this_ -> IO (Bool)
isValid_super object_ = (isValid_impl (javaCast object_ :: EditValidationView))

isValid_impl :: EditValidationView -> IO (Bool)
isValid_impl this = do
    javaCatchReturn $ do
        when (((jget this.base.id) == javaNull) || (Prelude.not (jio (StringValidationUtil.isNumber ((jio (StringValidationUtil.getInstance))) (jget (this).base.id))))) $ do
            javaReturn (False)
        assignedValue <- (InventoryEntity.getItem ((jio (InventoryEntityFactory.getInventoryEntityInstance ((jio (InventoryEntityFactory.getInstance)))))) (jget (this).base.id))
        jset (this).base.itemInterface (assignedValue)
        when ((jget (this).base.itemInterface) == javaNull) $ do
            javaReturn (False)
        downloadable <- (jparseInt (jio (ItemInterface.getDownloads ((jget (this).base.itemInterface)))))
        if (downloadable /= 0) then do
            downloadItemsEntity <- (DownloadItemsEntityFactory.getDownloadItemsEntityInstance ((jio (DownloadItemsEntityFactory.getInstance))))
            vector <- (DownloadItemsEntity.getForItem_j2 downloadItemsEntity (jget (this).base.id) (jget (this).downloadItemId))
            when ((jio (BasicArrayList.size vector)) /= 1) $ do
                javaReturn (False)
            jset (this).base.downloadableItem ((javaCast (jio (BasicArrayList.get vector 0)) :: DownloadableItem.DownloadableItem))
        else do
            javaReturn (False)
        jpure (True)


toValidationInfoDoc :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc object_ = jmethod object_ "toValidationInfoDoc" (\() -> (toValidationInfoDoc_impl (javaCast object_ :: EditValidationView))) ()

toValidationInfoDoc_super :: (JavaObjectClass this_) => this_ -> IO (Document.Document)
toValidationInfoDoc_super object_ = (toValidationInfoDoc_impl (javaCast object_ :: EditValidationView))

toValidationInfoDoc_impl :: EditValidationView -> IO (Document.Document)
toValidationInfoDoc_impl this = do
        jpure (javaNull)


toValidationInfoNode :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode object_ a1 = jmethod object_ "toValidationInfoNode" (\() -> (toValidationInfoNode_impl (javaCast object_ :: EditValidationView))) () a1

toValidationInfoNode_super :: (JavaObjectClass this_) => this_ -> Document.Document -> IO (Node.Node)
toValidationInfoNode_super object_ a1 = (toValidationInfoNode_impl (javaCast object_ :: EditValidationView)) a1

toValidationInfoNode_impl :: EditValidationView -> Document.Document -> IO (Node.Node)
toValidationInfoNode_impl this document = do
        jpure (javaNull)


-- throws MoneyException
validationInfo :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo object_ = jmethod object_ "validationInfo" (\() -> (validationInfo_impl (javaCast object_ :: EditValidationView))) ()

validationInfo_super :: (JavaObjectClass this_) => this_ -> IO (String)
validationInfo_super object_ = (validationInfo_impl (javaCast object_ :: EditValidationView))

validationInfo_impl :: EditValidationView -> IO (String)
validationInfo_impl this = do
        stringBuffer <- (StringMaker.new_)
        when (((jget (this).base.id) == javaNull) || (Prelude.not (jio (StringValidationUtil.isNumber ((jio (StringValidationUtil.getInstance))) (jget (this).base.id))))) $ do
            Control.Monad.void (StringMaker.append stringBuffer "Id is not valid.<br />")
        when ((jio (InventoryEntity.getItem ((jio (InventoryEntityFactory.getInventoryEntityInstance ((jio (InventoryEntityFactory.getInstance)))))) (jget (this).base.id))) == javaNull) $ do
            Control.Monad.void (StringMaker.append stringBuffer "Item does not exist.<br />")
        downloadable <- (jparseInt (jio (ItemInterface.getDownloads ((jget (this).base.itemInterface)))))
        if (downloadable /= 0) then do
            when ((jget (this).base.downloadableItem) == javaNull) $ do
                Control.Monad.void (StringMaker.append stringBuffer "DownloadableItem does not exist for item.<br />")
        else do
            Control.Monad.void (StringMaker.append stringBuffer "Item should not have DownloadableItem.<br />")
        (StringMaker.toString stringBuffer)


-- throws Exception
getTransformInfoInterface :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface object_ = jmethod object_ "getTransformInfoInterface" (\() -> (getTransformInfoInterface_impl (javaCast object_ :: EditValidationView))) ()

getTransformInfoInterface_super :: (JavaObjectClass this_) => this_ -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_super object_ = (getTransformInfoInterface_impl (javaCast object_ :: EditValidationView))

getTransformInfoInterface_impl :: EditValidationView -> IO (TransformInfoInterface.TransformInfoInterface)
getTransformInfoInterface_impl this = do
        (DownloadableInventoryItemView.getTransformInfoInterface_super this.base)


