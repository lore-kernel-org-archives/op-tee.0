Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 905F1606A31F
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=Ol5xYl2I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=gfFUBG7C
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id DCA4E50380
	for <op-tee@archiver.kernel.org>; Tue, 29 Dec 2026 09:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1798534844;
	bh=N9EEo4BO+3y685UCBcBQlHKadhOgH3lr3/JyEn3mfP0=;
	h=Date:Subject:References:In-Reply-To:To:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=Ol5xYl2IjuT1KbtCqIIKIv7za5fJQ8I1DSu/5cv7kIoOpzo997A4bM/yjIVIZCPRM
	 r/ZLLrhPgKz02cOLJb2wH8XvoFw2jAKJadCt7cop/vVuwQ2ljTsxKvdrXQAMsXMGPX
	 hiuGtIimuS1AcaxKyELe/OJFiPnZeY6JWCFceldiT+q/Bzcls+6AcxDBcwGFpg7j3F
	 nYYtRhMMNRUcKYGppcIi0BrAT6vlnVh3yvPNSiGrQ2iDTXAfxembguDP1ggMTVTRVk
	 zfr8YBTGxwPYgRKwh108RqVfdaWJAeJ1XRmMf0AuWslUQOnl46NOo12ZcCxAA0Z0kH
	 NSyFynCtj5FbQ==
Received: from mx5.sberdevices.ru (mx5.sberdevices.ru [95.181.183.35])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 55344454CF
	for <op-tee@lists.trustedfirmware.org>; Thu, 24 Dec 2026 09:02:30 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=salutedevices.com header.i=@salutedevices.com header.a=rsa-sha256 header.s=post header.b=gfFUBG7C;
	dkim-atps=neutral
Received: from p-antispam-ksmg-gc-msk01.sberdevices.ru (localhost [127.0.0.1])
	by mx5.sberdevices.ru (Postfix) with ESMTP id 0E5C1240054;
	Thu, 24 Dec 2026 12:02:29 +0300 (MSK)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx5.sberdevices.ru 0E5C1240054
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salutedevices.com;
	s=post; t=1798102949;
	bh=6vNWHm/rW52x0vjXx2clP/YuHnkPuhPsAfWnYJcHaIM=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-ID:To:From;
	b=gfFUBG7C1EQqMrxANzwHC+cvbcwsRO9Bh0ZT306InpjNZujzY4wIG8z/7KSSB+bWF
	 k6551NfdfRLXuRuoPGtdiaAXeT12KTfaXDcbvhJxIAHZ6MCFVnw1MfYeQNv3uM08eP
	 2NsyZQI1REAmvDjpodW5IwoB7RD3jOZ1D29trO6iYSFGahMd3/D72pKXZdt/XvOJbG
	 ELQcqz8b+opLpYkhE1kpUQxYasv7iwCj/z8fg0Q6ZYDLQPf7792+gL4KXzoWK2b/Nr
	 t46puunkh8qC8t5MDjmkyIC27Q/9RdjLER6GCIoKxdIjxavPozfkZDvHvS3QjC4rrF
	 t1Y42wtKrx1kA==
Received: from smtp.sberdevices.ru (p-exch-cas-s-m2.sberdevices.ru [172.16.210.3])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(Client CN "*.sberdevices.ru", Issuer "Russian Trusted Sub CA" (not verified))
	by mx5.sberdevices.ru (Postfix) with ESMTPS;
	Thu, 24 Dec 2026 12:02:28 +0300 (MSK)
Date: Thu, 24 Dec 2026 11:53:09 +0300
Subject: [PATCH 4/6] tee_core: forbid new clients during shutdown
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261224-optee_fix_reboot_hangs-v1-4-f6445b1e28bb@salutedevices.com>
References: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
In-Reply-To: <20261224-optee_fix_reboot_hangs-v1-0-f6445b1e28bb@salutedevices.com>
To: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>
X-Mailer: b4 0.14.2
X-ClientProxiedBy: p-exch-cas-s-m2.sberdevices.ru (172.16.210.3) To
 p-exch-cas-s-m2.sberdevices.ru (172.16.210.3)
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: eabachinin@salutedevices.com
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_from_domain_doesnt_match_to}, d41d8cd98f00b204e9800998ecf8427e.com:7.1.1;smtp.sberdevices.ru:5.0.1,7.1.1;salutedevices.com:7.1.1;127.0.0.199:7.1.2, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208754 [Dec 24 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.1.8310, bases: 2026/12/24 08:02:00 #29043616
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-KATA-Status: Not Scanned
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 5
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-4.00 / 15.00];
	BAYES_HAM(-3.00)[100.00%];
	DMARC_POLICY_ALLOW(-0.50)[salutedevices.com,quarantine];
	R_DKIM_ALLOW(-0.20)[salutedevices.com:s=post];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:210756, ipnet:95.181.183.0/24, country:RU];
	RCPT_COUNT_SEVEN(0.00)[8];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-0.997];
	HAS_XOIP(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[salutedevices.com,gmail.com,lists.trustedfirmware.org,vger.kernel.org,linuxtesting.org];
	SUSPICIOUS_AUTH_ORIGIN(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[salutedevices.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 55344454CF
X-Spamd-Bar: ----
X-MailFrom: eabachinin@salutedevices.com
X-Mailman-Rule-Hits: nonmember-moderation
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0
Message-ID-Hash: G5FSD6TQYZQLEBLFJBCMKQUU6LAGBSCA
X-Message-ID-Hash: G5FSD6TQYZQLEBLFJBCMKQUU6LAGBSCA
X-Mailman-Approved-At: Tue, 29 Dec 2026 09:00:08 +0000
CC: kernel@salutedevices.com, evgen89bachinin@gmail.com, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, rulkc@linuxtesting.org, Evgeny Bachinin <eabachinin@salutedevices.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/G5FSD6TQYZQLEBLFJBCMKQUU6LAGBSCA/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Evgeny Bachinin via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Evgeny Bachinin <eabachinin@salutedevices.com>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drivers having clients which are able to sleep must forbid new clients
to open the device file and wake up currently waiting clients in order
to avoid hangs during shutting down.

Patch forbids both userspace and in-kernel new TEEC clients in one
place inside teedev_open(). This could be sufficient, since RPC-related
code-paths are common for both client's flavors and defended against
hangs via supp_nowait setting, teedev->shutdown flag and supp.ctx.

Nevertheless, the ioctl-related code-path (for userspace clients) and
open_session & invoke_func (for in-kernel clients) are additionally
guarded, but tee_release() and in-kernel TEEC cleanup API are not
touched because they must be called for any currently running clients
to cleanup resources.

Signed-off-by: Evgeny Bachinin <eabachinin@salutedevices.com>
---
 drivers/tee/tee_core.c   | 64 ++++++++++++++++++++++++++++++++++++++++++------
 include/linux/tee_core.h | 18 ++++++++++++--
 2 files changed, 72 insertions(+), 10 deletions(-)

diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
index 4b2cd20a716cecf8b89fa9ef1c64c301337e2635..0b9539fb78643aed477c503dc8655136aaa16965 100644
--- a/drivers/tee/tee_core.c
+++ b/drivers/tee/tee_core.c
@@ -43,13 +43,30 @@ static DEFINE_SPINLOCK(driver_lock);
 static const struct class tee_class;
 static dev_t tee_devt;
 
+/* Must be called with teedev->mutex held. */
+static bool __tee_device_get(struct tee_device *teedev)
+{
+	if (!teedev->desc)
+		return false;
+	teedev->num_users++;
+	return true;
+}
+
 struct tee_context *teedev_open(struct tee_device *teedev)
 {
 	int rc;
 	struct tee_context *ctx;
 
-	if (!tee_device_get(teedev))
+	mutex_lock(&teedev->mutex);
+	if (READ_ONCE(teedev->shutdown)) {
+		mutex_unlock(&teedev->mutex);
+		return ERR_PTR(-ENODEV);
+	}
+	if (!__tee_device_get(teedev)) {
+		mutex_unlock(&teedev->mutex);
 		return ERR_PTR(-EINVAL);
+	}
+	mutex_unlock(&teedev->mutex);
 
 	ctx = kzalloc_obj(*ctx);
 	if (!ctx) {
@@ -971,6 +988,15 @@ static long tee_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	struct tee_context *ctx = filp->private_data;
 	void __user *uarg = (void __user *)arg;
 
+	if (cmd != TEE_IOC_CLOSE_SESSION && cmd != TEE_IOC_CANCEL) {
+		mutex_lock(&ctx->teedev->mutex);
+		if (READ_ONCE(ctx->teedev->shutdown)) {
+			mutex_unlock(&ctx->teedev->mutex);
+			return -ENODEV;
+		}
+		mutex_unlock(&ctx->teedev->mutex);
+	}
+
 	switch (cmd) {
 	case TEE_IOC_VERSION:
 		return tee_ioctl_version(ctx, uarg);
@@ -1245,14 +1271,12 @@ EXPORT_SYMBOL_GPL(tee_device_put);
 
 bool tee_device_get(struct tee_device *teedev)
 {
+	bool ret;
+
 	mutex_lock(&teedev->mutex);
-	if (!teedev->desc) {
-		mutex_unlock(&teedev->mutex);
-		return false;
-	}
-	teedev->num_users++;
+	ret = __tee_device_get(teedev);
 	mutex_unlock(&teedev->mutex);
-	return true;
+	return ret;
 }
 EXPORT_SYMBOL_GPL(tee_device_get);
 
@@ -1288,6 +1312,14 @@ void tee_device_unregister(struct tee_device *teedev)
 }
 EXPORT_SYMBOL_GPL(tee_device_unregister);
 
+void tee_device_set_shutdown(struct tee_device *teedev)
+{
+	mutex_lock(&teedev->mutex);
+	WRITE_ONCE(teedev->shutdown, true);
+	mutex_unlock(&teedev->mutex);
+}
+EXPORT_SYMBOL_GPL(tee_device_set_shutdown);
+
 /**
  * tee_get_drvdata() - Return driver_data pointer
  * @teedev:	Device containing the driver_data pointer
@@ -1340,7 +1372,9 @@ tee_client_open_context(struct tee_context *start,
 		put_dev = dev;
 
 		ctx = teedev_open(container_of(dev, struct tee_device, dev));
-	} while (IS_ERR(ctx) && PTR_ERR(ctx) != -ENOMEM);
+	} while (IS_ERR(ctx) &&
+			PTR_ERR(ctx) != -ENOMEM &&
+			PTR_ERR(ctx) != -ENODEV);
 
 	put_device(put_dev);
 	/*
@@ -1374,6 +1408,13 @@ int tee_client_open_session(struct tee_context *ctx,
 			    struct tee_ioctl_open_session_arg *arg,
 			    struct tee_param *param)
 {
+	mutex_lock(&ctx->teedev->mutex);
+	if (READ_ONCE(ctx->teedev->shutdown)) {
+		mutex_unlock(&ctx->teedev->mutex);
+		return -ENODEV;
+	}
+	mutex_unlock(&ctx->teedev->mutex);
+
 	if (!ctx->teedev->desc->ops->open_session)
 		return -EINVAL;
 	return ctx->teedev->desc->ops->open_session(ctx, arg, param);
@@ -1400,6 +1441,13 @@ int tee_client_invoke_func(struct tee_context *ctx,
 			   struct tee_ioctl_invoke_arg *arg,
 			   struct tee_param *param)
 {
+	mutex_lock(&ctx->teedev->mutex);
+	if (READ_ONCE(ctx->teedev->shutdown)) {
+		mutex_unlock(&ctx->teedev->mutex);
+		return -ENODEV;
+	}
+	mutex_unlock(&ctx->teedev->mutex);
+
 	if (!ctx->teedev->desc->ops->invoke_func)
 		return -EINVAL;
 	return ctx->teedev->desc->ops->invoke_func(ctx, arg, param);
diff --git a/include/linux/tee_core.h b/include/linux/tee_core.h
index f993d5118eddabcc55205fca8542c47eb73550cb..cd9d896e7fe386c9339f48bad7d670110e916f63 100644
--- a/include/linux/tee_core.h
+++ b/include/linux/tee_core.h
@@ -51,10 +51,11 @@ enum tee_dma_heap_id {
  * @cdev:	embedded cdev
  * @num_users:	number of active users of this device
  * @c_no_users:	completion used when unregistering the device
- * @mutex:	mutex protecting @num_users and @idr
+ * @mutex:	mutex protecting @num_users, @idr, @shutdown
  * @idr:	register of user space shared memory objects allocated or
  *		registered on this device
  * @pool:	shared memory pool
+ * @shutdown:	signal that shutdown is in progress
  */
 struct tee_device {
 	char name[TEE_MAX_DEV_NAME_LEN];
@@ -67,10 +68,11 @@ struct tee_device {
 
 	size_t num_users;
 	struct completion c_no_users;
-	struct mutex mutex;	/* protects num_users and idr */
+	struct mutex mutex;	/* protects num_users, idr, shutdown */
 
 	struct idr idr;
 	struct tee_shm_pool *pool;
+	bool shutdown;
 };
 
 /**
@@ -215,6 +217,18 @@ int tee_device_register(struct tee_device *teedev);
  */
 void tee_device_unregister(struct tee_device *teedev);
 
+/**
+ * tee_device_set_shutdown() - mark a TEE device as shutting down
+ * @teedev:	the TEE device to mark
+ *
+ * Sets the @shutdown flag of @teedev to signal a shutdown is in progress and
+ * block the opening of new TEE contexts and future TEE API/tee_ioctl calls;
+ * existing cleanup paths intentionally remain allowed.
+ *
+ * Context: This function may sleep.
+ */
+void tee_device_set_shutdown(struct tee_device *teedev);
+
 int tee_device_register_dma_heap(struct tee_device *teedev,
 				 enum tee_dma_heap_id id,
 				 struct tee_protmem_pool *pool);

-- 
2.34.1

