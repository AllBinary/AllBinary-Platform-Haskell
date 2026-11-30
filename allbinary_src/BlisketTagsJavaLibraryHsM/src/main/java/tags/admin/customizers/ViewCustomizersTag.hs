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
-- package tags.admin.customizers
module ViewCustomizersTag (module ViewCustomizersTag, module StoreValidationTransformTag) where

import StoreValidationTransformTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, doStartTag, doStartTag_super, doStartTag_impl)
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
import qualified JspTagException -- javax.servlet.jsp.JspTagException
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified StoreValidationTransformTag -- tags.StoreValidationTransformTag

default (Int, Int64, Double)

data ViewCustomizersTag = ViewCustomizersTag
    { header_ :: JavaHeader
    , base :: StoreValidationTransformTag.StoreValidationTransformTag
    }

instance JavaNull ViewCustomizersTag where
    javaNull = javaNullRecord "ViewCustomizersTag"

instance JavaEquals ViewCustomizersTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq ViewCustomizersTag where
    (==) = jrecordEquals

instance JavaObjectClass ViewCustomizersTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "tags.admin.customizers.ViewCustomizersTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (StoreValidationTransformTag.StoreValidationTransformTag) a => JavaFieldOf.JFieldOf n ViewCustomizersTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

newRecord_ :: IO ViewCustomizersTag
newRecord_ = do
    base <- StoreValidationTransformTag.newRecord_
    let header_ = base.header_
    let this = ViewCustomizersTag header_ base
    jregisterLevel header_ this
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: ViewCustomizersTag -> IO ()
initFields_ this = do
    pure ()

new_ :: IO ViewCustomizersTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: ViewCustomizersTag -> IO ()
init_ this = do
        StoreValidationTransformTag.init_ this.base
        initFields_ this
        pure ()
        pure ()


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: ViewCustomizersTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: ViewCustomizersTag))

doStartTag_impl :: ViewCustomizersTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagRedirect (jget (this).base.pageContext) e)
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            Control.Monad.void (StoreValidationTransformTag.setName this "Add Validation Customizers View")
            Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.admin.customizers.CustomizersValidationView")
            javaReturn =<< (StoreValidationTransformTag.doStartTag_super this.base)


