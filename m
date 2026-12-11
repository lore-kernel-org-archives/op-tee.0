Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3ADC606A31A
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:46:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.trustedfirmware.org header.i=@lists.trustedfirmware.org header.a=rsa-sha256 header.s=2024 header.b=fsQLQkPF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C37t0Dur
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 216324571E
	for <op-tee@archiver.kernel.org>; Fri, 11 Dec 2026 10:46:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=lists.trustedfirmware.org; s=2024; t=1796985992;
	bh=/GdqT58pZ1w55CpN4MF83kS212sA8zIQ0fCaMPNP6RU=;
	h=To:Subject:Date:In-Reply-To:References:CC:List-Id:List-Archive:
	 List-Help:List-Owner:List-Post:List-Subscribe:List-Unsubscribe:
	 From:Reply-To:From;
	b=fsQLQkPF4e8XipLMhD3O3jRsiOAGasZCUtmJxzAc1XHIcnalWIBJbsXWXw+lM/olZ
	 gLfQCk9Wd6T882W7uhV8b4QXvCikmzVAQPbCsVowpilD7wCTfsfDhNFddQDyKHS2VB
	 7GCoLdE3SIqPI1QxKsbG4yc5OD0K0oRQWlzTSYBv50HCQbcsX8MofmB0x15gWWLK+u
	 zChAYd++xEbjL2bkxNHQZfuXsvi960NvXbKZMOUaJlAshk+BW/4adsW74PwewDmcWz
	 PCiSbgeaNAeXTLvu3ycvSxANHDzlrHwYfHS0ofqdSG3SRLe8asP8tKftOLVDu3Si6v
	 VzFmeGkYa5/ZA==
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 96AA250373
	for <op-tee@lists.trustedfirmware.org>; Fri, 11 Dec 2026 10:43:32 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C37t0Dur;
	dkim-atps=neutral
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5BCFA60CA0;
	Fri, 11 Dec 2026 10:43:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE901F0093B;
	Fri, 11 Dec 2026 10:43:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985812;
	bh=5aOR/t/uVyu4LJJqrwiGjT021b+nSfXsc6P518KU6mg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C37t0Durm3g0rBnsl+CNXhQrlbYZKsdPokzquZkNO8u1IvbjMHlcUM2XuxbCA1evF
	 clc39k/+iUgdBu+AEtt4Z66LlHxrqogGcSAuevfoDH0/FESoeOSJVHixVUbyX6GZeg
	 QBvOcmCovpXuHDK0kS5CKeERZM4IRCTmh7RsBUJ8hgsd0/VDugHHA8oD8801+fbNZP
	 TjUIiNNMiMEnR+GbxEnr4KglfQmpqDq4VEc5lSnQ17/r+ZGpHBWpSiOO8s9YfoMRd5
	 xcvtOf+OeKrtNuIPZf8EBfl946JmCtKSgt4WbmvFZNE2IjvveMOTO9PvOJOuKwnCMs
	 zLXqYYLPhrGVw==
To: lee@kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	Gavin Liu <gavin.liu@mediatek.com>,
	op-tee@lists.trustedfirmware.org
Subject: [PATCH 09/10] tee: optee: Preserve notification arriving concurrently with wait timeout
Date: Fri, 11 Dec 2026 10:40:38 +0000
Message-ID: <20261211104200.3403178-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.20 / 15.00];
	WHITELIST_SPF_DKIM(-3.00)[kernel.org:d:+,kernel.org:s:+];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	DMARC_POLICY_ALLOW(-0.50)[kernel.org,quarantine];
	R_MISSING_CHARSET(0.50)[];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_DKIM_ALLOW(-0.20)[kernel.org:s=k20260515];
	RCVD_IN_DNSWL_MED(-0.20)[172.105.4.254:from];
	R_SPF_ALLOW(-0.20)[+ip4:172.105.4.254:c];
	MIME_GOOD(-0.10)[text/plain];
	TO_DN_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:63949, ipnet:172.105.0.0/19, country:SG];
	NEURAL_HAM(-0.00)[-0.997];
	DWL_DNSWL_BLOCKED(0.00)[kernel.org:dkim];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[100.103.45.18:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	DKIM_TRACE(0.00)[kernel.org:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 96AA250373
X-Spamd-Bar: ------
Message-ID-Hash: 75UD4XAYV5DHIYHTNIVZJIMJVNS4D5TI
X-Message-ID-Hash: 75UD4XAYV5DHIYHTNIVZJIMJVNS4D5TI
X-MailFrom: lee@kernel.org
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/75UD4XAYV5DHIYHTNIVZJIMJVNS4D5TI/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
From: Lee Jones via OP-TEE <op-tee@lists.trustedfirmware.org>
Reply-To: Lee Jones <lee@kernel.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In optee_notif_wait(), if wait_for_completion_timeout() times out and
optee_notif_send() delivers the notification before optee->notif.lock
is reacquired, optee_notif_wait() still returns -ETIMEDOUT and removes
the entry, silently losing the delivered notification.

Check try_wait_for_completion(&entry->c) after reacquiring
optee->notif.lock and clear the -ETIMEDOUT error if a completion
arrived in the race window.

Fixes: 14ca6401d870 ("optee: add timeout value to optee_notif_wait() to support timeout")
Closes: https://sashiko.dev/#/bug/linux-f8336f88-5583-4ce3-84db-1dd236ce0fa0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/optee/notif.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tee/optee/notif.c b/drivers/tee/optee/notif.c
index 2bf5ce397233..a535858a04a2 100644
--- a/drivers/tee/optee/notif.c
+++ b/drivers/tee/optee/notif.c
@@ -77,6 +77,9 @@ int optee_notif_wait(struct optee *optee, u_int key, u32 timeout)
 	}
 	spin_lock_irqsave(&optee->notif.lock, flags);
 
+	if (rc == -ETIMEDOUT && try_wait_for_completion(&entry->c))
+		rc = 0;
+
 	list_del(&entry->link);
 out:
 	spin_unlock_irqrestore(&optee->notif.lock, flags);
-- 
2.56.1.987.g2ec0ab4260-goog

