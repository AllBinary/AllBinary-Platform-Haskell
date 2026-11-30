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
-- package tags.generic.user
module UserTag (module UserTag, module StoreValidationTransformTag) where

import StoreValidationTransformTag hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, setRole, setRole_super, setRole_impl, doStartTag, doStartTag_super, doStartTag_impl, role)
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
import qualified HashMap -- same package or java.lang
import qualified ValidationTransformTag -- same package or java.lang
import qualified TransformTag -- same package or java.lang
import qualified TransformInfoTag -- same package or java.lang
import qualified ModifyTag -- same package or java.lang
import qualified HelperTag -- same package or java.lang
import qualified PropertiesTag -- same package or java.lang
import qualified CommandTag -- same package or java.lang
import qualified CustomTagSupport -- same package or java.lang
import qualified JspTagException -- javax.servlet.jsp.JspTagException
import qualified UserRoleData -- org.allbinary.business.user.role.UserRoleData
import qualified AbResponseHandler -- org.allbinary.logic.communication.http.request.AbResponseHandler
import qualified StoreValidationTransformTag -- tags.StoreValidationTransformTag
import qualified GLOBALS2 -- org.allbinary.globals.GLOBALS2

default (Int, Int64, Double)

data UserTag = UserTag
    { header_ :: JavaHeader
    , base :: StoreValidationTransformTag.StoreValidationTransformTag
    , role :: IORef (String)
    }

instance JavaNull UserTag where
    javaNull = javaNullRecord "UserTag"

instance JavaEquals UserTag where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq UserTag where
    (==) = jrecordEquals

instance JavaObjectClass UserTag where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "tags.generic.user.UserTag"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (StoreValidationTransformTag.StoreValidationTransformTag) a => JavaFieldOf.JFieldOf n UserTag a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (String)) => JavaFieldOf.JFieldOf "role" UserTag a where
    jfieldOf object = object.role

newRecord_ :: IO UserTag
newRecord_ = do
    base <- StoreValidationTransformTag.newRecord_
    let header_ = base.header_
    role <- newIORef ""
    let this = UserTag header_ base role
    jregisterLevel header_ this
    jregisterMethod header_ "setRole" (\() -> setRole_impl this)
    jregisterMethod header_ "doStartTag" (\() -> doStartTag_impl this)
    pure this

initFields_ :: UserTag -> IO ()
initFields_ this = do
    pure ()

new_ :: IO UserTag
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: UserTag -> IO ()
init_ this = do
        StoreValidationTransformTag.init_ this.base
        initFields_ this
        pure ()
        pure ()


setRole :: (JavaObjectClass this_) => this_ -> String -> IO (())
setRole object_ a1 = jmethod object_ "setRole" (\() -> (setRole_impl (javaCast object_ :: UserTag))) () a1

setRole_super :: (JavaObjectClass this_) => this_ -> String -> IO (())
setRole_super object_ a1 = (setRole_impl (javaCast object_ :: UserTag)) a1

setRole_impl :: UserTag -> String -> IO (())
setRole_impl this value = do
        jset (this).role (value)
        Control.Monad.void (HashMap.put ((jio (StoreValidationTransformTag.getPropertiesHashMap this))) (UserRoleData.nAME) (jget (this).role))
        pure ()


-- throws JspTagException
doStartTag :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag object_ = jmethod object_ "doStartTag" (\() -> (doStartTag_impl (javaCast object_ :: UserTag))) ()

doStartTag_super :: (JavaObjectClass this_) => this_ -> IO (Int)
doStartTag_super object_ = (doStartTag_impl (javaCast object_ :: UserTag))

doStartTag_impl :: UserTag -> IO (Int)
doStartTag_impl this = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            Control.Monad.void (AbResponseHandler.sendJspTagRedirect (jget (this).base.pageContext) e)
            javaReturn (sKIP_BODY :: Int)
            ) $ do
            when ((jio (StoreValidationTransformTag.getCommand this)) /= javaNull) $ do
                when ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.eDIT ++ GLOBALS2.eDIT)) - 1) == 0) $ do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Edit Session Validation User View - i.e. User Profile Edit")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.generic.user.EditValidationView")
                if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.nEW)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "New User View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.generic.user.NewUserView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).iNSERT)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Add Validation User View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.generic.user.AddValidationUserView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.vIEW)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Validation User View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.generic.user.ViewValidationUserView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.eDIT)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Validation User View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.generic.user.EditValidationUserView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).uPDATE)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Update Validation User View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.generic.user.UpdateValidationUserView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).dELETE)) - 1) == 0) then do
                    Control.Monad.void (StoreValidationTransformTag.setName this "Delete Validation User View")
                    Control.Monad.void (StoreValidationTransformTag.setObjectFile this "views.generic.user.DeleteValidationUserView")
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.bACKUP)) - 1) == 0) then do
                    javaThrow ((JavaException "Exception" "View not implemented"))
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (GLOBALS2.rESTORE)) - 1) == 0) then do
                    javaThrow ((JavaException "Exception" "View not implemented"))
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).dROP)) - 1) == 0) then do
                    javaThrow ((JavaException "Exception" "View not implemented"))
                else if ((Prelude.fromEnum (Prelude.compare (jio (StoreValidationTransformTag.getCommand this)) (jget ((jget (JavaFieldOf.jfieldOf @"commonStrings" (this)))).cREATE)) - 1) == 0) then do
                    javaThrow ((JavaException "Exception" "View not implemented"))
                else do
                    javaThrow ((JavaException "Exception" ("No Such View Command: " ++ (jio (StoreValidationTransformTag.getCommand this)))))
                javaReturn =<< (StoreValidationTransformTag.doStartTag_super this.base)
            javaThrow ((JavaException "Exception" "Command Null"))


