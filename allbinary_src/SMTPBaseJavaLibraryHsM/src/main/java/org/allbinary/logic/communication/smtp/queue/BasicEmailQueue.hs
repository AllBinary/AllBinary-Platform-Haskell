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
-- package org.allbinary.logic.communication.smtp.queue
module BasicEmailQueue (module BasicEmailQueue, module BasicQueue) where

import BasicQueue hiding (new_, init_, newRecord_, initFields_, header_, base, staticInit_, instanceInit_, registerInterface_, fromHeader_, instance_, new_1, new_2, new_3, new_4, new_5, new_6, new_7, new_8, new_9, init_1, init_2, init_3, init_4, init_5, init_6, init_7, init_8, init_9, new_10, new_11, new_12, new_13, new_14, new_15, init_10, init_11, init_12, init_13, init_14, init_15, getInstance, getInstance_super, getInstance_impl, offer, offer_super, offer_impl, remove_j1, remove_j1_super, remove_j1_impl, remove, remove_j0, remove_j0_super, remove_j0_impl, remove, post, post_super, post_impl, processAllUnsent, processAllUnsent_super, processAllUnsent_impl, send, send_super, send_impl, logUtil, instance_, basicEmailQueue)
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
import qualified Transport -- javax.mail.Transport
import qualified LogUtil -- org.allbinary.logic.communication.log.LogUtil
import qualified EmailInterface -- org.allbinary.logic.communication.smtp.EmailInterface
import qualified BasicQueue -- org.allbinary.logic.util.queue.BasicQueue
import qualified LogConfigTypeFactory -- org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
import qualified LogConfigTypes -- org.allbinary.logic.communication.log.config.type.LogConfigTypes
import qualified EmailQueueInterface

default (Int, Int64, Double)

-- implements EmailQueueInterface
data BasicEmailQueue = BasicEmailQueue
    { header_ :: JavaHeader
    , base :: BasicQueue.BasicQueue
    , logUtil :: IORef (LogUtil.LogUtil)
    }

instance JavaNull BasicEmailQueue where
    javaNull = javaNullRecord "BasicEmailQueue"

instance JavaEquals BasicEmailQueue where
    javaEquals object object2 = object.header_ == object2.header_

instance Eq BasicEmailQueue where
    (==) = jrecordEquals

instance JavaObjectClass BasicEmailQueue where
    jisNull = jrecordIsNull
    jheaderMaybe object = if jrecordIsNull object then Nothing else Just object.header_
    javaClassName _ = "org.allbinary.logic.communication.smtp.queue.BasicEmailQueue"

instance {-# OVERLAPPABLE #-} JavaFieldOf.JFieldOf n (BasicQueue.BasicQueue) a => JavaFieldOf.JFieldOf n BasicEmailQueue a where
    jfieldOf object = JavaFieldOf.jfieldOf @n object.base

instance (a ~ (LogUtil.LogUtil)) => JavaFieldOf.JFieldOf "logUtil" BasicEmailQueue a where
    jfieldOf object = object.logUtil

instance_ :: BasicEmailQueue
{-# NOINLINE instance_ #-}
instance_ = unsafePerformIO ((new_))

basicEmailQueue :: IORef (BasicEmailQueue)
{-# NOINLINE basicEmailQueue #-}
basicEmailQueue = unsafePerformIO (newIORef (javaNull))

newRecord_ :: IO BasicEmailQueue
newRecord_ = do
    base <- BasicQueue.newRecord_
    let header_ = base.header_
    logUtil <- newIORef javaNull
    let this = BasicEmailQueue header_ base logUtil
    jregisterLevel header_ this
    EmailQueueInterface.registerInterface_ header_
    jregisterMethod header_ "offer" (\() -> offer_impl this)
    jregisterMethod header_ "remove" (\() -> remove_j1_impl this)
    jregisterMethod header_ "remove_0" (\() -> remove_j0_impl this)
    jregisterMethod header_ "post" (\() -> post_impl this)
    jregisterMethod header_ "processAllUnsent" (\() -> processAllUnsent_impl this)
    jregisterMethod header_ "send" (\() -> send_impl this)
    pure this

initFields_ :: BasicEmailQueue -> IO ()
initFields_ this = do
    jset this.logUtil =<< (LogUtil.getInstance)
    pure ()

new_ :: IO BasicEmailQueue
new_ = do
    this <- newRecord_
    init_ this
    pure this

init_ :: BasicEmailQueue -> IO ()
init_ this = do
        BasicQueue.init_ this.base
        initFields_ this
        pure ()
        pure ()


getInstance :: IO (BasicEmailQueue)
getInstance = do
        when ((jget BasicEmailQueue.basicEmailQueue) == javaNull) $ do
            assignedValue <- (new_)
            jset BasicEmailQueue.basicEmailQueue (assignedValue)
        jpure ((jget BasicEmailQueue.basicEmailQueue))


-- throws Exception
offer :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (Bool)
offer object_ a1 = jmethod object_ "offer" (\() -> (offer_impl (javaCast object_ :: BasicEmailQueue))) () a1

offer_super :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (Bool)
offer_super object_ a1 = (offer_impl (javaCast object_ :: BasicEmailQueue)) a1

offer_impl :: BasicEmailQueue -> EmailInterface.EmailInterface -> IO (Bool)
offer_impl this emailInterface = do
        Control.Monad.void (BasicEmailQueue.offer this (javaCast emailInterface :: Any.Any))
        Control.Monad.void (BasicEmailQueue.post this emailInterface)
        jpure (True)


remove_j1 :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (())
remove_j1 object_ a1 = jmethod object_ "remove" (\() -> (remove_j1_impl (javaCast object_ :: BasicEmailQueue))) () a1

remove_j1_super :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (())
remove_j1_super object_ a1 = (remove_j1_impl (javaCast object_ :: BasicEmailQueue)) a1

remove_j1_impl :: BasicEmailQueue -> EmailInterface.EmailInterface -> IO (())
remove_j1_impl this emailInterface = do
        Control.Monad.void (BasicEmailQueue.remove_j1 this (javaCast emailInterface :: Any.Any))
        pure ()


remove_j0 :: (JavaObjectClass this_) => this_ -> IO (EmailInterface.EmailInterface)
remove_j0 object_ = jmethod object_ "remove_0" (\() -> (remove_j0_impl (javaCast object_ :: BasicEmailQueue))) ()

remove_j0_super :: (JavaObjectClass this_) => this_ -> IO (EmailInterface.EmailInterface)
remove_j0_super object_ = (remove_j0_impl (javaCast object_ :: BasicEmailQueue))

remove_j0_impl :: BasicEmailQueue -> IO (EmailInterface.EmailInterface)
remove_j0_impl this = do
        jpure (javaNull)

-- The Java overloads of remove by their parameter count
class JArity_BasicEmailQueue_remove f_ where
    remove :: f_
instance (JavaObjectClass this_, a1 ~ (EmailInterface.EmailInterface), r_ ~ (())) => JArity_BasicEmailQueue_remove (this_ -> a1 -> IO r_) where
    remove = remove_j1
instance (JavaObjectClass this_, r_ ~ (EmailInterface.EmailInterface)) => JArity_BasicEmailQueue_remove (this_ -> IO r_) where
    remove = remove_j0


-- throws Exception
post :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (())
post object_ a1 = jmethod object_ "post" (\() -> (post_impl (javaCast object_ :: BasicEmailQueue))) () a1

post_super :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (())
post_super object_ a1 = (post_impl (javaCast object_ :: BasicEmailQueue)) a1

post_impl :: BasicEmailQueue -> EmailInterface.EmailInterface -> IO (())
post_impl this emailInterface = do
        when (jio (BasicEmailQueue.send this emailInterface)) $ do
            Control.Monad.void (BasicEmailQueue.remove_j1 this emailInterface)
            Control.Monad.void (BasicEmailQueue.processAllUnsent this)
        pure ()


-- throws Exception
processAllUnsent :: (JavaObjectClass this_) => this_ -> IO (())
processAllUnsent object_ = jmethod object_ "processAllUnsent" (\() -> (processAllUnsent_impl (javaCast object_ :: BasicEmailQueue))) ()

processAllUnsent_super :: (JavaObjectClass this_) => this_ -> IO (())
processAllUnsent_super object_ = (processAllUnsent_impl (javaCast object_ :: BasicEmailQueue))

processAllUnsent_impl :: BasicEmailQueue -> IO (())
processAllUnsent_impl this = do
        size <- (BasicArrayList.size ((jget (JavaFieldOf.jfieldOf @"queueVector" this))))
        forM_ [0 .. size - 1] $ \index -> javaIteration (pure ()) $ do
            emailInterface <- jpure ((javaCast (jio (BasicArrayList.get ((jget (JavaFieldOf.jfieldOf @"queueVector" this))) index)) :: EmailInterface.EmailInterface))
            when (jio (BasicEmailQueue.send this emailInterface)) $ do
                Control.Monad.void (BasicEmailQueue.remove_j1 this emailInterface)
                Control.Monad.void (BasicEmailQueue.processAllUnsent this)
        pure ()


send :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (Bool)
send object_ a1 = jmethod object_ "send" (\() -> (send_impl (javaCast object_ :: BasicEmailQueue))) () a1

send_super :: (JavaObjectClass this_) => this_ -> EmailInterface.EmailInterface -> IO (Bool)
send_super object_ a1 = (send_impl (javaCast object_ :: BasicEmailQueue)) a1

send_impl :: BasicEmailQueue -> EmailInterface.EmailInterface -> IO (Bool)
send_impl this emailInterface = do
    javaCatchReturn $ do
        Control.Exception.handle (\(e :: JavaException) -> do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eMAILLOGGING))) $ do
                Control.Monad.void (LogUtil.put ((jget (this).logUtil)) ("Failed Email Send Debug: " ++ (jio (EmailInterface.getDebugInfo emailInterface))) this "send" e)
            javaReturn (False :: Bool)
            ) $ do
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eMAILLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Sending: " ++ (jio (EmailInterface.log emailInterface))) this "send")
            Control.Monad.void (Transport.send (jio (EmailInterface.getMimeMessage emailInterface)))
            when (jio (BasicArrayList.contains ((jget LogConfigTypes.lOGGING)) (jget ((jio (LogConfigTypeFactory.getInstance))).eMAILLOGGING))) $ do
                Control.Monad.void (LogUtil.putF ((jget (this).logUtil)) ("Email Send Debug: " ++ (jio (EmailInterface.getDebugInfo emailInterface))) this "send")
            javaReturn (True :: Bool)


